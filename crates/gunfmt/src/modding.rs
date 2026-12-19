//! Mods: folders of QScript patch files applied to the game's QB files.
//!
//! ```text
//! mods/my-mod/
//!   mod.txt                       optional, first line is shown as a description
//!   scripts/gun_params.q          patches scripts\gun_params.qb.xbx
//!   scripts/game/weapons.q        patches scripts\game\weapons.qb.xbx
//! ```
//!
//! A patch file only needs the globals and scripts it changes. Each one
//! replaces the item with the same name in *every* copy of the target file:
//! the loose file under `data/` and members of every archive (hi/lo detail
//! and the language variants of `qb.pak`). Names that don't exist yet are
//! appended.
//!
//! Applying always starts from pristine files: originals are copied to
//! `<game>/.gun-modding-backup/files/` the first time they're touched, and
//! restored before each apply and on `restore`.

use std::collections::{BTreeMap, HashMap};
use std::fs;
use std::path::{Path, PathBuf};

use crate::game::{self, file_id_name, is_archive};
use crate::pak::Pak;
use crate::qb::{QbFile, Value};
use crate::{text, Error, Result};

pub const BACKUP_DIR: &str = ".gun-modding-backup";
const STATE_FILE: &str = "state.txt";

fn io(p: &Path) -> impl Fn(std::io::Error) -> Error + '_ {
    move |e| Error::Format(format!("{}: {e}", p.display()))
}

/// FNV-1a, to notice files changed behind our back (e.g. by a Steam verify).
fn fnv(data: &[u8]) -> u64 {
    let mut h: u64 = 0xcbf2_9ce4_8422_2325;
    for &b in data {
        h ^= b as u64;
        h = h.wrapping_mul(0x0100_0000_01b3);
    }
    h
}

/// Normalise a member path for comparison: lowercase, backslashes.
pub fn norm(p: &str) -> String {
    p.replace('/', "\\").to_ascii_lowercase()
}

pub struct Patch {
    /// Target member path, e.g. `scripts\gun_params.qb.xbx`.
    pub target: String,
    pub source: PathBuf,
    pub qb: QbFile,
    /// Globals whose struct fields are merged rather than replaced.
    pub merges: Vec<u32>,
}

pub struct Mod {
    pub name: String,
    pub description: String,
    pub patches: Vec<Patch>,
}

impl Mod {
    pub fn load(dir: &Path) -> Result<Mod> {
        let name = dir
            .file_name()
            .map(|n| n.to_string_lossy().to_string())
            .unwrap_or_else(|| dir.display().to_string());
        let description = fs::read_to_string(dir.join("mod.txt"))
            .ok()
            .and_then(|s| s.lines().next().map(str::to_string))
            .unwrap_or_default();
        let mut patches = Vec::new();
        for f in game::files(dir).map_err(io(dir))? {
            if f.extension().is_none_or(|e| e != "q") {
                continue;
            }
            let rel = f
                .strip_prefix(dir)
                .unwrap()
                .to_string_lossy()
                .replace('\\', "/");
            let target = format!("{}.qb.xbx", rel.strip_suffix(".q").unwrap()).replace('/', "\\");
            let src = fs::read(&f).map_err(io(&f))?;
            let src: String = String::from_utf8(src.clone())
                .unwrap_or_else(|_| src.iter().map(|&b| b as char).collect());
            let (qb, merges) = text::compile_patch(&src)
                .map_err(|e| Error::Format(format!("{}: {e}", f.display())))?;
            patches.push(Patch {
                target,
                source: f,
                qb,
                merges,
            });
        }
        if patches.is_empty() {
            return Err(Error::Format(format!(
                "{}: no .q patch files found",
                dir.display()
            )));
        }
        Ok(Mod {
            name,
            description,
            patches,
        })
    }
}

/// Merge `patch` into `target` item by item. Items named in `merges`
/// update individual fields of an existing struct instead of replacing it.
pub fn merge(target: &mut QbFile, patch: &Patch) -> Result<(usize, usize)> {
    let target_path = patch.target.as_str();
    let merges = &patch.merges;
    let patch = &patch.qb;
    let default_id = target
        .items
        .first()
        .map_or_else(|| crate::qbkey(&file_id_name(target_path)), |i| i.file_id);
    let (mut replaced, mut added) = (0, 0);
    for it in &patch.items {
        let mut it = it.clone();
        if it.file_id == 0 {
            it.file_id = default_id;
        }
        let slot = target.items.iter_mut().find(|x| x.name == it.name);
        match (slot, merges.contains(&it.name)) {
            (Some(slot), true) => {
                let (Value::Struct(dst), Value::Struct(src)) = (&mut slot.value, &it.value) else {
                    return Err(Error::Format(format!(
                        "#merge target {:#010x} in {target_path} isn't a struct",
                        it.name
                    )));
                };
                for (k, v) in &src.items {
                    match dst.items.iter_mut().find(|(dk, _)| *k != 0 && dk == k) {
                        Some(field) => field.1 = v.clone(),
                        None => dst.items.push((*k, v.clone())),
                    }
                }
                replaced += 1;
            }
            (None, true) => {
                return Err(Error::Format(format!(
                    "#merge target {:#010x} doesn't exist in {target_path}",
                    it.name
                )))
            }
            (Some(slot), false) => {
                *slot = it;
                replaced += 1;
            }
            (None, false) => {
                target.items.push(it);
                added += 1;
            }
        }
    }
    Ok((replaced, added))
}

/// Where each QB member lives in the game.
#[derive(Default)]
pub struct Index {
    /// normalised member path -> loose files (relative to data/)
    pub loose: HashMap<String, Vec<PathBuf>>,
    /// normalised member path -> archives containing it (relative to data/)
    pub archived: HashMap<String, Vec<PathBuf>>,
}

impl Index {
    pub fn build(data_dir: &Path) -> Result<Index> {
        let mut ix = Index::default();
        for f in game::files(data_dir).map_err(io(data_dir))? {
            let rel = f.strip_prefix(data_dir).unwrap().to_path_buf();
            let rel_s = rel.to_string_lossy().to_string();
            if is_archive(&f) {
                let Ok(p) = game::read_pak(&f) else { continue };
                for n in p.entries.iter().filter_map(|e| e.name.as_deref()) {
                    ix.archived.entry(norm(n)).or_default().push(rel.clone());
                }
            } else if rel_s.to_ascii_lowercase().ends_with(".qb.xbx") {
                ix.loose.entry(norm(&rel_s)).or_default().push(rel);
            }
        }
        Ok(ix)
    }
}

/// Backup bookkeeping in `<game>/.gun-modding-backup/`.
pub struct Backup {
    root: PathBuf,
    data_dir: PathBuf,
    /// relative path -> hash of the bytes we last wrote
    pub written: BTreeMap<String, u64>,
    pub mods: Vec<String>,
}

impl Backup {
    pub fn open(game_dir: &Path) -> Result<Backup> {
        let root = game_dir.join(BACKUP_DIR);
        let mut b = Backup {
            root,
            data_dir: game_dir.join("data"),
            written: BTreeMap::new(),
            mods: Vec::new(),
        };
        if let Ok(s) = fs::read_to_string(b.root.join(STATE_FILE)) {
            for line in s.lines() {
                if let Some(m) = line.strip_prefix("mod\t") {
                    b.mods.push(m.to_string());
                } else if let Some(rest) = line.strip_prefix("file\t") {
                    if let Some((h, p)) = rest.split_once('\t') {
                        if let Ok(h) = u64::from_str_radix(h, 16) {
                            b.written.insert(p.to_string(), h);
                        }
                    }
                }
            }
        }
        Ok(b)
    }

    fn backup_path(&self, rel: &str) -> PathBuf {
        self.root.join("files").join(rel)
    }

    fn save(&self) -> Result<()> {
        fs::create_dir_all(&self.root).map_err(io(&self.root))?;
        let mut s = String::from("# gun-modding state; restore with `gun mod restore`\n");
        for m in &self.mods {
            s.push_str(&format!("mod\t{m}\n"));
        }
        for (p, h) in &self.written {
            s.push_str(&format!("file\t{h:016x}\t{p}\n"));
        }
        let p = self.root.join(STATE_FILE);
        fs::write(&p, s).map_err(io(&p))
    }

    /// Put every modified file back. Files that changed since we wrote them
    /// (e.g. restored by Steam) are left alone and their stale backup dropped.
    /// Returns (restored, skipped).
    pub fn restore(&mut self) -> Result<(usize, usize)> {
        let (mut restored, mut skipped) = (0, 0);
        for (rel, h) in std::mem::take(&mut self.written) {
            let live = self.data_dir.join(&rel);
            let bak = self.backup_path(&rel);
            let current = fs::read(&live).ok();
            if current.as_deref().map(fnv) == Some(h) {
                let orig = fs::read(&bak).map_err(io(&bak))?;
                fs::write(&live, orig).map_err(io(&live))?;
                restored += 1;
            } else {
                skipped += 1;
            }
            let _ = fs::remove_file(&bak);
        }
        self.mods.clear();
        // Leave other backups (e.g. exe/) alone; drop the root if it's empty.
        let _ = fs::remove_dir_all(self.root.join("files"));
        let _ = fs::remove_file(self.root.join(STATE_FILE));
        let _ = fs::remove_dir(&self.root);
        Ok((restored, skipped))
    }

    /// Write `data` to a game file, backing up the original first.
    fn write(&mut self, rel: &str, data: &[u8]) -> Result<()> {
        let live = self.data_dir.join(rel);
        let bak = self.backup_path(rel);
        if !bak.exists() {
            fs::create_dir_all(bak.parent().unwrap()).map_err(io(&bak))?;
            fs::copy(&live, &bak).map_err(io(&live))?;
        }
        fs::write(&live, data).map_err(io(&live))?;
        self.written.insert(rel.to_string(), fnv(data));
        Ok(())
    }
}

/// What `apply` did to one game file.
pub struct Change {
    pub file: String,
    pub detail: String,
}

/// Restore pristine files, then apply `mods` in order.
pub fn apply(game_dir: &Path, mods: &[Mod], dry_run: bool) -> Result<Vec<Change>> {
    let data_dir = game_dir.join("data");
    let mut backup = Backup::open(game_dir)?;
    if !dry_run {
        backup.restore()?;
    }
    let ix = Index::build(&data_dir)?;

    // Working set: loose files and archives, edited in memory.
    let mut loose: BTreeMap<PathBuf, QbFile> = BTreeMap::new();
    let mut paks: BTreeMap<PathBuf, Pak> = BTreeMap::new();
    let mut notes: BTreeMap<PathBuf, Vec<String>> = BTreeMap::new();

    for m in mods {
        for p in &m.patches {
            let key = norm(&p.target);
            let hits_loose = ix.loose.get(&key).cloned().unwrap_or_default();
            let hits_pak = ix.archived.get(&key).cloned().unwrap_or_default();
            if hits_loose.is_empty() && hits_pak.is_empty() {
                return Err(Error::Format(format!(
                    "{}: no game file named {} (check the path of {})",
                    m.name,
                    p.target,
                    p.source.display()
                )));
            }
            for rel in hits_loose {
                let q = match loose.get_mut(&rel) {
                    Some(q) => q,
                    None => {
                        let path = data_dir.join(&rel);
                        let q = QbFile::parse(&fs::read(&path).map_err(io(&path))?)?;
                        loose.entry(rel.clone()).or_insert(q)
                    }
                };
                let (r, a) = merge(q, p)?;
                notes
                    .entry(rel)
                    .or_default()
                    .push(format!("{}: {r} replaced, {a} added", m.name));
            }
            for rel in hits_pak {
                let pak = match paks.get_mut(&rel) {
                    Some(x) => x,
                    None => {
                        let pk = game::read_pak(&data_dir.join(&rel))?;
                        paks.entry(rel.clone()).or_insert(pk)
                    }
                };
                for e in pak
                    .entries
                    .iter_mut()
                    .filter(|e| e.name.as_deref().is_some_and(|n| norm(n) == key))
                {
                    let mut q = QbFile::parse(&e.data)?;
                    let (r, a) = merge(&mut q, p)?;
                    e.data = q.write();
                    notes.entry(rel.clone()).or_default().push(format!(
                        "{}: {} {r} replaced, {a} added",
                        m.name,
                        e.name.as_deref().unwrap_or("?")
                    ));
                }
            }
        }
    }

    let mut changes = Vec::new();
    for (rel, q) in &loose {
        let rel_s = rel.to_string_lossy().to_string();
        if !dry_run {
            backup.write(&rel_s, &q.write())?;
        }
        changes.push(Change {
            file: rel_s,
            detail: notes[rel].join("; "),
        });
    }
    for (rel, pak) in &paks {
        let rel_s = rel.to_string_lossy().to_string();
        let (pak_bytes, pab_bytes) = pak.write()?;
        if !dry_run {
            backup.write(&rel_s, &pak_bytes)?;
            if let Some(pab) = pab_bytes {
                let pab_rel = game::pab_path(rel).to_string_lossy().to_string();
                backup.write(&pab_rel, &pab)?;
            }
        }
        changes.push(Change {
            file: rel_s,
            detail: notes[rel].join("; "),
        });
    }
    if !dry_run {
        backup.mods = mods.iter().map(|m| m.name.clone()).collect();
        backup.save()?;
    }
    Ok(changes)
}
