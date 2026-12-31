//! Mods: folders of QScript patch files applied to the game's QB files.
//!
//! ```text
//! mods/my-mod/
//!   mod.txt                       optional, first line is shown as a description;
//!                                 `requires: a, b` names mods to apply first,
//!                                 `assets:` copies models, see [`Asset`],
//!                                 `stretch:` slows a camera down, see [`Stretch`],
//!                                 `folder:` moves a mission, see [`Folder`],
//!                                 `image:` loads a picture at startup, see
//!                                 [`add_image`],
//!                                 `weapon:` copies a first-person weapon, see
//!                                 [`Weapon`],
//!                                 `cutscene:` copies a cutscene, see [`Cutscene`]
//!   scripts/gun_params.q          patches scripts\gun_params.qb.xbx
//!   scripts/game/weapons.q        patches scripts\game\weapons.qb.xbx
//!   missions/m_bo/geometry.obj    adds scenery to a stock mission, see
//!                                 [`crate::geometry`]
//!   custom/m_example/             a custom mission, see [`crate::mission`]
//! ```
//!
//! A patch file only needs the globals and scripts it changes. Each one
//! replaces the item with the same name in *every* copy of the target file:
//! the loose file under `data/` and members of every archive (hi/lo detail
//! and the language variants of `qb.pak`). Names that don't exist yet are
//! appended. `#merge` and `#append` add to an existing struct or array.
//!
//! Applying always starts from pristine files: originals are copied to
//! `<game>/.gun-modding-backup/files/` the first time they're touched, and
//! restored before each apply and on `restore`. Files that a mod adds are
//! deleted at the same points.

use std::collections::{BTreeMap, HashMap};
use std::fs;
use std::path::{Path, PathBuf};

use crate::game::{self, file_id_name, is_archive};
use crate::geometry::Geometry;
use crate::mission::{self, Mission};
use crate::pak::{Entry, Pak};
use crate::qb::{QbFile, Struct, Value};
use crate::{qbkey, text, Error, Result};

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
    /// Structs (or arrays) that are added to rather than replaced.
    pub merges: Vec<u32>,
}

/// `folder: <mission> <folder>` in `mod.txt`: also put a stock mission's
/// archives, as patched by the mods, in another folder. The game looks for a
/// mission called `<x>_intro` in the folder `<x>`, not in its own.
pub struct Folder {
    pub mission: String,
    pub folder: String,
}

impl Folder {
    fn parse(line: &str) -> Option<Folder> {
        let words: Vec<&str> = line.split_whitespace().collect();
        let [mission, folder] = words[..] else {
            return None;
        };
        // It becomes part of a path.
        let ok = |w: &str| w.chars().all(|c| c.is_ascii_alphanumeric() || c == '_');
        (ok(mission) && ok(folder)).then(|| Folder {
            mission: mission.to_string(),
            folder: folder.to_string(),
        })
    }

    /// The mission's archives and where the copies go, relative to `data/`.
    fn archives(&self, ix: &Index, detail: &str) -> Result<Vec<(PathBuf, PathBuf)>> {
        let dir = find_pak(ix, detail, &self.mission)
            .and_then(|p| p.parent())
            .ok_or_else(|| {
                Error::Format(format!("folder: the game has no mission {}", self.mission))
            })?;
        let to = dir.with_file_name(&self.folder);
        Ok(ix
            .archives
            .iter()
            .filter(|a| a.parent() == Some(dir))
            .map(|a| (a.clone(), to.join(a.file_name().unwrap())))
            .collect())
    }
}

/// `assets: <mission> <donor> <id>...` in `mod.txt`: copy models into the
/// archive of a stock mission, or of one of the mod's custom missions or
/// [`Cutscene`]s, from that of another mission, a zone, one of the player's
/// outfits or a cutscene. An id is the checksum that names the model in the
/// donor. Its textures come along.
///
/// `<id>:<bone>` ties the whole model to one bone. The heads in cutscenes need
/// it: they have a face skeleton of their own, which the game's people lack.
/// `+<raise>` after that moves it up, or down if negative, see [`crate::model::raise`].
pub struct Asset {
    pub mission: String,
    pub donor: String,
    pub ids: Vec<Model>,
}

/// A model to copy: `<id>[:<bone>][+<raise>]`.
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Model {
    pub id: u32,
    /// The bone to tie it to.
    pub bone: Option<u16>,
    /// How far to move it up.
    pub raise: Option<f32>,
}

impl Model {
    fn parse(s: &str) -> Option<Model> {
        let (s, raise) = match s.split_once('+') {
            Some((s, by)) => (s, Some(by.parse().ok().filter(|v: &f32| v.is_finite())?)),
            None => (s, None),
        };
        let (id, bone) = match s.split_once(':') {
            Some((id, bone)) => (id, Some(bone.parse().ok()?)),
            None => (s, None),
        };
        let id = u32::from_str_radix(id.strip_prefix("0x")?, 16).ok()?;
        Some(Model { id, bone, raise })
    }
}

impl Asset {
    fn parse(line: &str) -> Option<Asset> {
        let mut words = line.split_whitespace();
        let (mission, donor) = (words.next()?.to_string(), words.next()?.to_string());
        let ids = words.map(Model::parse).collect::<Option<Vec<_>>>()?;
        (!ids.is_empty()).then_some(Asset {
            mission,
            donor,
            ids,
        })
    }

    /// Returns the number of files copied. What `to` already has is kept.
    /// `default_group` is for an archive with no group of its own.
    fn copy(&self, from: &Pak, to: &mut Pak, default_group: u32) -> Result<usize> {
        // An id is the checksum of a path plus that of the kind of archive,
        // so a model from a zone gets a new one. It's the same for all
        // missions but m_s_master, which is loaded next to another one.
        let skin = |e: &&Entry| e.kind == qbkey(".skin") && e.pak_a != 0;
        let group = to
            .entries
            .iter()
            .find(skin)
            .map_or(default_group, |e| e.pak_a);
        let new_id = |id: u32, e: &Entry| id.wrapping_sub(e.pak_a).wrapping_add(group);
        let mut copied = 0;
        for &Model { id, bone, raise } in &self.ids {
            let find = |id| from.entries.iter().find(|e| e.name_a == id);
            let model = find(id).ok_or_else(|| {
                Error::Format(format!("assets: {} has no file {id:#010x}", self.donor))
            })?;
            // A model names its textures here, and they have to come first.
            let textures = (model.pak_b != 0).then(|| find(model.pak_b)).flatten();
            for e in textures.into_iter().chain([model]) {
                let mut e = Entry {
                    name_a: new_id(e.name_a, e),
                    pak_a: group,
                    ..e.clone()
                };
                if let Some(t) = textures.filter(|t| t.name_a == e.pak_b) {
                    e.pak_b = new_id(t.name_a, t);
                }
                if to.entries.iter().any(|x| x.name_a == e.name_a) {
                    continue;
                }
                if e.kind == model.kind {
                    if let Some(bone) = bone {
                        crate::model::tie_to_bone(&mut e.data, bone)?;
                    }
                    if let Some(by) = raise {
                        crate::model::raise(&mut e.data, by)?;
                    }
                }
                let last = |kind| to.entries.iter().rposition(|x| x.kind == kind);
                let mut at = last(model.kind)
                    .or_else(|| last(qbkey(".skin")))
                    .map_or(0, |i| i + 1);
                // The model goes after the textures that were just added.
                if e.pak_b != 0 && to.entries.get(at).is_some_and(|x| x.name_a == e.pak_b) {
                    at += 1;
                }
                to.entries.insert(at, e);
                copied += 1;
            }
        }
        Ok(copied)
    }
}

/// `textures: <mission> <donor> <id>...` in `mod.txt`: textures for the scenery that
/// the mod gives a mission, from another mission or a zone.
pub struct Textures(Asset);

impl Textures {
    fn parse(line: &str) -> Option<Textures> {
        let plain = |m: &Model| m.bone.is_none() && m.raise.is_none();
        Asset::parse(line)
            .filter(|a| a.ids.iter().all(plain))
            .map(Textures)
    }

    /// Into the dictionary of the scenery, which the last `.geom` names.
    fn copy(&self, from: &Pak, to: &mut Pak) -> Result<()> {
        let bad = |what: String| Error::Format(format!("textures: {what}"));
        let Textures(a) = self;
        let (tex, stex) = (qbkey(".tex"), qbkey(".stex"));
        let geom = to.entries.iter().rfind(|e| e.kind == qbkey(".geom"));
        let id = geom.map(|e| e.pak_b);
        let own = to
            .entries
            .iter_mut()
            .find(|e| Some(e.name_a) == id && e.kind == tex)
            .ok_or_else(|| bad(format!("the assets_from of {} has no scenery", a.mission)))?;
        for id in a.ids.iter().map(|m| m.id) {
            let mut dictionaries = from
                .entries
                .iter()
                .filter(|e| [tex, stex].contains(&e.kind));
            own.data = dictionaries
                .find_map(|e| crate::model::add_textures(&own.data, &e.data, &[id]).ok())
                .ok_or_else(|| bad(format!("{} has no {id:#010x} that can be copied", a.donor)))?;
        }
        Ok(())
    }
}

/// `weapon: <name> <type> <donor>` in `mod.txt`: copy one of the game's
/// first-person weapons to another name, and maybe another type (`rifle`,
/// `pistol`, `sharpshooter`, `bow`). A weapon can only show those of its own type.
/// The model of the copy is `weapons\FP_<name>\FP_<name>.skin`.
pub struct Weapon {
    pub name: String,
    pub kind: String,
    pub donor: String,
}

impl Weapon {
    fn parse(line: &str) -> Option<Weapon> {
        let words: Vec<&str> = line.split_whitespace().collect();
        let [name, kind, donor] = words[..] else {
            return None;
        };
        // They become part of a path.
        let ok = |w: &&str| w.chars().all(|c| c.is_ascii_alphanumeric() || c == '_');
        words.iter().all(ok).then(|| Weapon {
            name: name.to_string(),
            kind: kind.to_string(),
            donor: donor.to_string(),
        })
    }

    /// The donor's archive and where the copy goes, relative to `data/`.
    /// `detail` is `hi` or `lo`.
    fn archives<'a>(&self, ix: &'a Index, detail: &str) -> Result<(&'a PathBuf, PathBuf)> {
        let dir = format!("weapons{detail}\\");
        let find = |start: &str, end: &str| {
            ix.archives.iter().find(|a| {
                let a = norm(&a.to_string_lossy());
                a.starts_with(&norm(start)) && a.ends_with(&norm(end))
            })
        };
        let end = format!("\\{0}\\{0}.pak.xbx", self.donor);
        let from = find(&dir, &end)
            .ok_or_else(|| Error::Format(format!("weapon: the game has no {}", self.donor)))?;
        let to = find(&format!("{dir}{}\\", self.kind), ".pak.xbx")
            .and_then(|a| a.parent()?.parent())
            .ok_or_else(|| Error::Format(format!("weapon: the game has no type {}", self.kind)))?
            .join(&self.name)
            .join(format!("{}.pak.xbx", self.name));
        Ok((from, to))
    }

    /// Give the model and its textures the ids of the new name. The donor may be
    /// loaded at the same time.
    fn rename(&self, pak: &mut Pak) -> Result<()> {
        let model = qbkey(&format!("models\\weapons\\FP_{0}\\FP_{0}.skin", self.name));
        let textures = qbkey(&format!("models\\weapons\\FP_{0}\\FP_{0}.tex", self.name));
        let skin = pak
            .entries
            .iter_mut()
            .find(|e| e.kind == qbkey(".skin"))
            .ok_or_else(|| Error::Format(format!("weapon: {} has no model", self.donor)))?;
        skin.name_a = model;
        let old = std::mem::replace(&mut skin.pak_b, textures);
        pak.entries
            .iter_mut()
            .find(|e| e.name_a == old)
            .ok_or_else(|| Error::Format(format!("weapon: {} has no textures", self.donor)))?
            .name_a = textures;
        Ok(())
    }
}

/// `stretch: <cutscene> <factor> <track>...` in `mod.txt`: slow down camera
/// tracks of a cutscene, which are named `CAM_0`, `CAM_1` and so on.
pub struct Stretch {
    pub cutscene: String,
    pub factor: u16,
    pub tracks: Vec<String>,
}

impl Stretch {
    fn parse(line: &str) -> Option<Stretch> {
        let mut words = line.split_whitespace();
        let cutscene = words.next()?.to_string();
        let factor = words.next()?.parse().ok().filter(|f| *f > 0)?;
        let tracks: Vec<String> = words.map(str::to_string).collect();
        (!tracks.is_empty()).then_some(Stretch {
            cutscene,
            factor,
            tracks,
        })
    }

    /// The cutscene's archives in `cutsceneshi` or `cutsceneslo`.
    fn archives<'a>(&self, ix: &'a Index, detail: &str) -> Vec<&'a PathBuf> {
        let folder = norm(&format!("cutscenes{detail}\\{}\\", self.cutscene));
        ix.archives
            .iter()
            .filter(|p| norm(&p.to_string_lossy()).starts_with(&folder))
            .collect()
    }
}

/// `cutscene: <name> <donor>` in `mod.txt`: copy one of the game's cutscenes to
/// another name. Patch files and `assets:` lines can then change the copy, by the
/// new name, and the donor stays as it is. It plays as `cutscenes\\<name>.cut`,
/// and without a sound: the game has none by that name.
pub struct Cutscene {
    pub name: String,
    pub donor: String,
}

impl Cutscene {
    fn parse(line: &str) -> Option<Cutscene> {
        let words: Vec<&str> = line.split_whitespace().collect();
        let [name, donor] = words[..] else {
            return None;
        };
        // They become part of paths, which the game makes lowercase.
        let ok = |w: &str| {
            w.chars()
                .all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == '_')
        };
        (ok(name) && ok(&donor.to_ascii_lowercase())).then(|| Cutscene {
            name: name.to_string(),
            donor: donor.to_ascii_lowercase(),
        })
    }

    /// The donor's name in `s` changed to the new one, where it starts a part of
    /// a path or name.
    fn rename(&self, s: &str) -> String {
        let (low, mut out, mut at) = (s.to_ascii_lowercase(), String::new(), 0);
        while let Some(i) = low[at..].find(&self.donor).map(|i| i + at) {
            let end = i + self.donor.len();
            let starts = i == 0 || matches!(low.as_bytes()[i - 1], b'\\' | b'/');
            let ends = low[end..]
                .chars()
                .next()
                .is_none_or(|c| !c.is_ascii_alphanumeric());
            out.push_str(&s[at..i]);
            out.push_str(if starts && ends {
                &self.name
            } else {
                &s[i..end]
            });
            at = end;
        }
        out + &s[at..]
    }

    fn rename_value(&self, v: &mut Value) {
        match v {
            Value::String(s) | Value::LocalString(s) => {
                // Latin-1, but the paths in question are ASCII.
                if let Ok(t) = std::str::from_utf8(s) {
                    *s = self.rename(t).into_bytes();
                }
            }
            Value::Struct(s) => s.items.iter_mut().for_each(|(_, v)| self.rename_value(v)),
            Value::Array(a) => a.items.iter_mut().for_each(|v| self.rename_value(v)),
            _ => {}
        }
    }

    /// Copies of the donor's archives under the new name, by path under `data/`.
    fn copy(&self, ix: &Index, backup: &Backup) -> Result<Vec<(PathBuf, Pak)>> {
        let mut out = Vec::new();
        for detail in ["hi", "lo"] {
            let folder = norm(&format!("cutscenes{detail}\\{}\\", self.donor));
            let from: Vec<&PathBuf> = ix
                .archives
                .iter()
                .filter(|p| norm(&p.to_string_lossy()).starts_with(&folder))
                .collect();
            if from.is_empty() {
                return Err(Error::Format(format!(
                    "cutscene: the game has no {} to copy",
                    self.donor
                )));
            }
            // What the game looks up by a name made from the cutscene's: these,
            // and a startup script for each archive.
            let mut globals: Vec<String> = ["_cifstruct", "_cam_paks", "_subtitles"]
                .map(str::to_string)
                .to_vec();
            for p in &from {
                let file = norm(&p.file_name().unwrap_or_default().to_string_lossy());
                let stem = file.split('.').next().unwrap_or_default();
                if let Some(part) = stem.strip_prefix(&self.donor) {
                    globals.push(format!("{part}_startup"));
                }
            }
            for p in from {
                let to = PathBuf::from(self.rename(&p.to_string_lossy()));
                let mut pak = pristine_pak(backup, p)?;
                for e in &mut pak.entries {
                    let Some(old) = &e.name else { continue };
                    let path = self.rename(old);
                    let id_name = file_id_name(&path);
                    let mut q = QbFile::parse(&e.data)?;
                    for i in &mut q.items {
                        i.file_id = qbkey(&id_name);
                        for g in &globals {
                            if i.name == qbkey(&format!("{}{g}", self.donor)) {
                                i.name = qbkey(&format!("{}{g}", self.name));
                            }
                        }
                        self.rename_value(&mut i.value);
                    }
                    e.data = q.write();
                    e.name_a = qbkey(path.strip_suffix(".xbx").unwrap_or(&path));
                    e.name_b = qbkey(&format!("{id_name}.xbx"));
                    e.name = Some(path);
                }
                out.push((to, pak));
            }
        }
        Ok(out)
    }
}

/// Multiply every time in a camera's `.ska` by `factor`. After a 44-byte header
/// come rotation keys, position keys and events (field of view, scripts to
/// run), 16 bytes each and starting with their frame, at 60 a second.
fn stretch_camera(ska: &mut [u8], factor: u16) -> Option<()> {
    const HEADER: usize = 44;
    let count = |at: usize| Some(u16::from_le_bytes(ska.get(at..at + 2)?.try_into().ok()?));
    let (bones, rot, pos, events) = (*ska.get(13)?, count(14)?, count(16)?, count(18)?);
    let keys = usize::from(rot) + usize::from(pos) + usize::from(events);
    if bones != 1 || ska.len() != HEADER + 16 * keys {
        return None;
    }
    let seconds = f32::from_le_bytes(ska[8..12].try_into().ok()?);
    ska[8..12].copy_from_slice(&(seconds * f32::from(factor)).to_le_bytes());
    for at in (HEADER..ska.len()).step_by(16) {
        let frame = &mut ska[at..at + 4];
        let old = u32::from_le_bytes((&*frame).try_into().ok()?);
        frame.copy_from_slice(&old.checked_mul(u32::from(factor))?.to_le_bytes());
    }
    Some(())
}

pub struct Mod {
    pub name: String,
    pub description: String,
    /// Mods that have to be applied before this one.
    pub requires: Vec<String>,
    pub assets: Vec<Asset>,
    pub textures: Vec<Textures>,
    pub stretches: Vec<Stretch>,
    pub folders: Vec<Folder>,
    /// Paths under `data/images`, without `.img.xbx`.
    pub images: Vec<String>,
    pub weapons: Vec<Weapon>,
    pub cutscenes: Vec<Cutscene>,
    pub patches: Vec<Patch>,
    pub missions: Vec<Mission>,
    /// More scenery for stock missions: `missions/<id>/geometry.obj`.
    pub scenery: Vec<(String, Geometry)>,
}

impl Mod {
    pub fn load(dir: &Path) -> Result<Mod> {
        let name = dir
            .file_name()
            .map(|n| n.to_string_lossy().to_string())
            .unwrap_or_else(|| dir.display().to_string());
        let info = fs::read_to_string(dir.join("mod.txt")).unwrap_or_default();
        let description = info.lines().next().unwrap_or_default().to_string();
        let requires: Vec<String> = info
            .lines()
            .skip(1)
            .filter_map(|l| l.trim().strip_prefix("requires:"))
            .flat_map(|l| l.split(','))
            .map(|m| m.trim().to_string())
            .filter(|m| !m.is_empty())
            .collect();
        let assets = info
            .lines()
            .skip(1)
            .filter_map(|l| l.trim().strip_prefix("assets:"))
            .map(|l| {
                Asset::parse(l).ok_or_else(|| {
                    Error::Format(format!(
                        "{}: expected `assets: <mission> <donor> 0x<id>[:<bone>][+<raise>]...`",
                        dir.join("mod.txt").display()
                    ))
                })
            })
            .collect::<Result<Vec<Asset>>>()?;
        let textures = info
            .lines()
            .skip(1)
            .filter_map(|l| l.trim().strip_prefix("textures:"))
            .map(|l| {
                Textures::parse(l).ok_or_else(|| {
                    Error::Format(format!(
                        "{}: expected `textures: <mission> <donor> 0x<id>...`",
                        dir.join("mod.txt").display()
                    ))
                })
            })
            .collect::<Result<Vec<Textures>>>()?;
        let stretches = info
            .lines()
            .skip(1)
            .filter_map(|l| l.trim().strip_prefix("stretch:"))
            .map(|l| {
                Stretch::parse(l).ok_or_else(|| {
                    Error::Format(format!(
                        "{}: expected `stretch: <cutscene> <factor> <track>...`",
                        dir.join("mod.txt").display()
                    ))
                })
            })
            .collect::<Result<Vec<Stretch>>>()?;
        let folders = info
            .lines()
            .skip(1)
            .filter_map(|l| l.trim().strip_prefix("folder:"))
            .map(|l| {
                Folder::parse(l).ok_or_else(|| {
                    Error::Format(format!(
                        "{}: expected `folder: <mission> <folder>`",
                        dir.join("mod.txt").display()
                    ))
                })
            })
            .collect::<Result<Vec<Folder>>>()?;
        let weapons = info
            .lines()
            .skip(1)
            .filter_map(|l| l.trim().strip_prefix("weapon:"))
            .map(|l| {
                Weapon::parse(l).ok_or_else(|| {
                    Error::Format(format!(
                        "{}: expected `weapon: <name> <type> <donor>`",
                        dir.join("mod.txt").display()
                    ))
                })
            })
            .collect::<Result<Vec<Weapon>>>()?;
        let cutscenes = info
            .lines()
            .skip(1)
            .filter_map(|l| l.trim().strip_prefix("cutscene:"))
            .map(|l| {
                Cutscene::parse(l).ok_or_else(|| {
                    Error::Format(format!(
                        "{}: expected `cutscene: <name> <donor>`, the name in lowercase",
                        dir.join("mod.txt").display()
                    ))
                })
            })
            .collect::<Result<Vec<Cutscene>>>()?;
        let images = info
            .lines()
            .skip(1)
            .filter_map(|l| l.trim().strip_prefix("image:"))
            .map(|l| l.trim().to_string())
            .collect();
        let mut patches = Vec::new();
        let mut missions = Vec::new();
        let mut scenery = Vec::new();
        let custom = dir.join(mission::DIR);
        if custom.is_dir() {
            let mut dirs = fs::read_dir(&custom)
                .and_then(|d| {
                    d.map(|e| e.map(|e| e.path()))
                        .collect::<std::io::Result<Vec<PathBuf>>>()
                })
                .map_err(io(&custom))?;
            dirs.retain(|d| d.is_dir());
            dirs.sort();
            for d in dirs {
                let m = Mission::load(&d)?;
                let (qb, merges) = m.registration();
                patches.push(Patch {
                    target: mission::LINKS_FILE.to_string(),
                    source: d.join("mission.q"),
                    qb,
                    merges,
                });
                missions.push(m);
            }
        }
        for f in game::files(dir).map_err(io(dir))? {
            if f.starts_with(&custom) {
                continue;
            }
            if f.starts_with(dir.join("missions")) && f.ends_with("geometry.obj") {
                let id = f.parent().and_then(|d| d.file_name()).unwrap_or_default();
                let g = Geometry::parse(&text::read_source(&f)?)
                    .map_err(|e| Error::Format(format!("{}: {e}", f.display())))?;
                scenery.push((id.to_string_lossy().to_string(), g));
                continue;
            }
            if f.extension().is_none_or(|e| e != "q") {
                continue;
            }
            let rel = f
                .strip_prefix(dir)
                .unwrap()
                .to_string_lossy()
                .replace('\\', "/");
            let target = format!("{}.qb.xbx", rel.strip_suffix(".q").unwrap()).replace('/', "\\");
            let src = text::read_source(&f)?;
            let (qb, merges) = text::compile_patch(&src)
                .map_err(|e| Error::Format(format!("{}: {e}", f.display())))?;
            patches.push(Patch {
                target,
                source: f,
                qb,
                merges,
            });
        }
        // A mod can be nothing but a list of others.
        if patches.is_empty() && requires.is_empty() {
            return Err(Error::Format(format!(
                "{}: no .q patch files found",
                dir.display()
            )));
        }
        Ok(Mod {
            name,
            description,
            requires,
            assets,
            textures,
            stretches,
            folders,
            images,
            weapons,
            cutscenes,
            patches,
            missions,
            scenery,
        })
    }
}

/// Load mods in the order given, each one after the mods it requires. Those
/// are looked up in the same folder as the mod that needs them.
pub fn load_all(dirs: &[PathBuf]) -> Result<Vec<Mod>> {
    fn visit(dir: &Path, mods: &mut Vec<Mod>, open: &mut Vec<String>) -> Result<()> {
        // Resolves names like "." and ".." too.
        let dir = &dir.canonicalize().map_err(io(dir))?;
        let m = Mod::load(dir)?;
        if mods.iter().any(|x| x.name == m.name) {
            return Ok(());
        }
        if open.contains(&m.name) {
            return Err(Error::Format(format!(
                "mods require each other: {} -> {}",
                open.join(" -> "),
                m.name
            )));
        }
        open.push(m.name.clone());
        for r in &m.requires {
            let d = dir.with_file_name(r);
            if !d.is_dir() {
                return Err(Error::Format(format!(
                    "{} requires the mod {r}, which isn't at {}",
                    m.name,
                    d.display()
                )));
            }
            visit(&d, mods, open)?;
        }
        open.pop();
        mods.push(m);
        Ok(())
    }
    let mut mods = Vec::new();
    for d in dirs {
        visit(d, &mut mods, &mut Vec::new())?;
    }
    Ok(mods)
}

/// Globals and scripts that more than one mod replaces: only the last one
/// takes effect.
pub fn conflicts(mods: &[Mod]) -> Vec<String> {
    let mut seen: HashMap<(String, u32), &str> = HashMap::new();
    let mut out = Vec::new();
    for m in mods {
        for p in &m.patches {
            for i in p.qb.items.iter().filter(|i| !p.merges.contains(&i.name)) {
                let Some(first) = seen.insert((norm(&p.target), i.name), &m.name) else {
                    continue;
                };
                if first == m.name {
                    continue;
                }
                let src = text::read_source(&p.source).unwrap_or_default();
                let name = src
                    .split(|c: char| !c.is_ascii_alphanumeric() && c != '_')
                    .find(|w| qbkey(w) == i.name)
                    .map_or_else(|| format!("{:#010x}", i.name), str::to_string);
                out.push(format!(
                    "{first} and {} both replace {name} in {}; using {}'s",
                    m.name, p.target, m.name
                ));
            }
        }
    }
    out
}

/// Merge `patch` into `target` item by item. Items named in `merges`
/// update fields of an existing struct, or add to the end of an existing
/// array, instead of replacing it.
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
                match (&mut slot.value, &it.value) {
                    (Value::Struct(dst), Value::Struct(src)) => {
                        for (k, v) in &src.items {
                            match dst.items.iter_mut().find(|(dk, _)| *k != 0 && dk == k) {
                                Some(field) => field.1 = v.clone(),
                                None => dst.items.push((*k, v.clone())),
                            }
                        }
                    }
                    (Value::Array(dst), Value::Array(src)) => {
                        if dst.items.is_empty() {
                            dst.elem_type = src.elem_type;
                        } else if !src.items.is_empty() && dst.elem_type != src.elem_type {
                            return Err(Error::Format(format!(
                                "#append target {:#010x} in {target_path} holds another type",
                                it.name
                            )));
                        }
                        dst.items.extend(src.items.iter().cloned());
                    }
                    (_, src) => {
                        let (d, t) = match src {
                            Value::Struct(_) => ("#merge", "a struct"),
                            _ => ("#append", "an array"),
                        };
                        return Err(Error::Format(format!(
                            "{d} target {:#010x} in {target_path} isn't {t}",
                            it.name
                        )));
                    }
                }
                replaced += 1;
            }
            (None, true) => {
                return Err(Error::Format(if it.name == qbkey(mission::REGISTRY) {
                    "custom missions need the custom-missions mod: add `requires: custom-missions` to mod.txt".into()
                } else {
                    format!(
                        "#merge or #append target {:#010x} doesn't exist in {target_path}",
                        it.name
                    )
                }))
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
    for &name in merges {
        mission::resort_nodes(target, name)
            .map_err(|m| Error::Format(format!("{target_path}: {m}")))?;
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
    /// every archive (relative to data/)
    pub archives: Vec<PathBuf>,
}

impl Index {
    pub fn build(data_dir: &Path) -> Result<Index> {
        let mut ix = Index::default();
        for f in game::files(data_dir).map_err(io(data_dir))? {
            let rel = f.strip_prefix(data_dir).unwrap().to_path_buf();
            let rel_s = rel.to_string_lossy().to_string();
            if is_archive(&f) {
                ix.archives.push(rel.clone());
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
    /// same, for files that aren't part of the game
    pub created: BTreeMap<String, u64>,
    pub mods: Vec<String>,
}

impl Backup {
    pub fn open(game_dir: &Path) -> Result<Backup> {
        let root = game_dir.join(BACKUP_DIR);
        let mut b = Backup {
            root,
            data_dir: game_dir.join("data"),
            written: BTreeMap::new(),
            created: BTreeMap::new(),
            mods: Vec::new(),
        };
        if let Ok(s) = fs::read_to_string(b.root.join(STATE_FILE)) {
            for line in s.lines() {
                if let Some(m) = line.strip_prefix("mod\t") {
                    b.mods.push(m.to_string());
                    continue;
                }
                let (files, rest) = if let Some(r) = line.strip_prefix("file\t") {
                    (&mut b.written, r)
                } else if let Some(r) = line.strip_prefix("new\t") {
                    (&mut b.created, r)
                } else {
                    continue;
                };
                if let Some((h, p)) = rest.split_once('\t') {
                    if let Ok(h) = u64::from_str_radix(h, 16) {
                        files.insert(p.to_string(), h);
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
        for (p, h) in &self.created {
            s.push_str(&format!("new\t{h:016x}\t{p}\n"));
        }
        let p = self.root.join(STATE_FILE);
        fs::write(&p, s).map_err(io(&p))
    }

    /// Put every modified file back and delete the ones mods added. Files that changed since we wrote them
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
        for (rel, h) in std::mem::take(&mut self.created) {
            let live = self.data_dir.join(&rel);
            match fs::read(&live) {
                Ok(d) if fnv(&d) == h => {
                    fs::remove_file(&live).map_err(io(&live))?;
                    // Only those that are empty now go.
                    for dir in live.ancestors().skip(1) {
                        if dir == self.data_dir || fs::remove_dir(dir).is_err() {
                            break;
                        }
                    }
                    restored += 1;
                }
                Ok(_) => skipped += 1,
                Err(_) => {}
            }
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
        if !live.exists() {
            fs::create_dir_all(live.parent().unwrap()).map_err(io(&live))?;
            fs::write(&live, data).map_err(io(&live))?;
            self.created.insert(rel.to_string(), fnv(data));
            return Ok(());
        }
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

/// The archive `<dir>/<id>/<id>.pak.xbx`, relative to `data/`.
fn find_pak<'a>(ix: &'a Index, dir: &str, id: &str) -> Option<&'a PathBuf> {
    let want = norm(&format!("{dir}\\{id}\\{id}.pak.xbx"));
    ix.archives
        .iter()
        .find(|p| norm(&p.to_string_lossy()) == want)
}

/// Add the archives of copied cutscenes to `pak_sizes_xbx`. The game makes room for
/// an archive by the size given there, and crashes without one. There is a table for
/// each level of detail, as only the big textures differ.
fn register_sizes(
    data_dir: &Path,
    ix: &Index,
    mods: &[Mod],
    loose: &mut BTreeMap<PathBuf, QbFile>,
    paks: &mut BTreeMap<PathBuf, Pak>,
    notes: &mut BTreeMap<PathBuf, Vec<String>>,
) -> Result<()> {
    let mut sizes: BTreeMap<&str, Vec<(u32, i32)>> = BTreeMap::new();
    for c in mods.iter().flat_map(|m| &m.cutscenes) {
        for detail in ["hi", "lo"] {
            let folder = norm(&format!("cutscenes{detail}\\{}\\", c.name));
            for (rel, pak) in paks.iter() {
                let path = norm(&rel.to_string_lossy());
                if !path.starts_with(&folder) {
                    continue;
                }
                let file = path.rsplit(['\\', '/']).next().unwrap_or_default();
                let stem = file.split('.').next().unwrap_or_default();
                let size = pak.write()?.0.len() as i32;
                sizes.entry(detail).or_default().push((qbkey(stem), size));
            }
        }
    }
    if sizes.is_empty() {
        return Ok(());
    }
    let add = |q: &mut QbFile, detail: &str| {
        for i in &mut q.items {
            if i.name == qbkey("pak_sizes_xbx") {
                let Value::Struct(table) = &mut i.value else {
                    continue;
                };
                for &(name, size) in &sizes[detail] {
                    let size = Value::Struct(Struct {
                        items: vec![(qbkey("size"), Value::Int(size))],
                    });
                    table.items.retain(|(n, _)| *n != name);
                    table.items.push((name, size));
                }
            } else if i.name == qbkey("pak_sizes_xbx_largest") {
                if let Value::Int(largest) = &mut i.value {
                    let most = sizes[detail].iter().map(|s| s.1).max();
                    *largest = most.unwrap_or(0).max(*largest);
                }
            }
        }
    };
    let key = norm("scripts\\pak_sizes_xbx.qb.xbx");
    let note = || "sizes of the copied cutscenes".to_string();
    // The loose one is that of the small textures.
    for rel in ix.loose.get(&key).into_iter().flatten() {
        if !loose.contains_key(rel) {
            let path = data_dir.join(rel);
            let q = QbFile::parse(&fs::read(&path).map_err(io(&path))?)?;
            loose.insert(rel.clone(), q);
        }
        add(loose.get_mut(rel).unwrap(), "lo");
        notes.entry(rel.clone()).or_default().push(note());
    }
    for rel in ix.archived.get(&key).into_iter().flatten() {
        if !paks.contains_key(rel) {
            paks.insert(rel.clone(), game::read_pak(&data_dir.join(rel))?);
        }
        let hi = norm(&rel.to_string_lossy()).starts_with(&norm("pakhi\\"));
        for e in &mut paks.get_mut(rel).unwrap().entries {
            if e.name.as_deref().is_some_and(|n| norm(n) == key) {
                let mut q = QbFile::parse(&e.data)?;
                add(&mut q, if hi { "hi" } else { "lo" });
                e.data = q.write();
            }
        }
        notes.entry(rel.clone()).or_default().push(note());
    }
    Ok(())
}

/// The archive with the models of a cutscene, for `missionshi` or `missionslo`.
fn find_cutscene<'a>(ix: &'a Index, detail: &str, id: &str) -> Option<&'a PathBuf> {
    let want = norm(&format!(
        "{}\\{id}\\xbx\\{id}_main\\{id}_main.pak.xbx",
        detail.replace("missions", "cutscenes")
    ));
    ix.archives
        .iter()
        .find(|p| norm(&p.to_string_lossy()) == want)
}

/// `image: <path>` in `mod.txt`: add a picture from `data/images` to the global
/// archive. Most are there twice, but some that the game doesn't use are only
/// loose files, and `LoadTexture` finds nothing but the archive at startup.
fn add_image(global: &mut Pak, path: &str, data: Vec<u8>) -> Result<bool> {
    let kind = qbkey(".img");
    let name = path.rsplit(['/', '\\']).next().unwrap_or(path);
    let id = qbkey(name);
    if global
        .entries
        .iter()
        .any(|e| e.kind == kind && e.name_a == id)
    {
        return Ok(false);
    }
    let last = global
        .entries
        .iter()
        .rposition(|e| e.kind == kind)
        .ok_or_else(|| Error::Format("image: the global archive has no pictures".into()))?;
    let e = Entry {
        name_a: id,
        data,
        ..global.entries[last].clone()
    };
    global.entries.insert(last + 1, e);
    Ok(true)
}

fn mission_pak<'a>(ix: &'a Index, id: &str, detail: &str) -> Result<&'a PathBuf> {
    find_pak(ix, detail, id)
        .ok_or_else(|| Error::Format(format!("assets: the game has no mission {id}")))
}

/// The pristine archive of a stock mission, for its textures and geometry.
fn donor_pak(ix: &Index, backup: &Backup, id: &str, detail: &str) -> Result<Pak> {
    pristine_pak(backup, mission_pak(ix, id, detail)?)
}

/// The pristine archive that an `assets:` line copies from.
fn asset_donor(ix: &Index, backup: &Backup, a: &Asset, detail: &str) -> Result<Pak> {
    let rel = ["missions", "zones", "player"]
        .iter()
        .find_map(|d| find_pak(ix, &detail.replace("missions", d), &a.donor))
        .or_else(|| find_cutscene(ix, detail, &a.donor))
        .ok_or_else(|| {
            Error::Format(format!(
                "assets: the game has no mission, zone, player outfit or cutscene {}",
                a.donor
            ))
        })?;
    pristine_pak(backup, rel)
}

fn pristine_pak(backup: &Backup, rel: &Path) -> Result<Pak> {
    // On a dry run the live file may still be a modded one.
    let bak = backup.backup_path(&rel.to_string_lossy());
    game::read_pak(&if bak.exists() {
        bak
    } else {
        backup.data_dir.join(rel)
    })
}

/// The sounds of a stock mission for `sounds_from`: their table and the data.
/// The table is in the archive of the mission's intro, or in its main one.
fn mission_sounds(
    ix: &Index,
    backup: &Backup,
    to: &Mission,
    donor: &str,
    detail: &str,
) -> Result<(Entry, Vec<u8>)> {
    let none = || Error::Format(format!("sounds_from: {donor} has no sounds of its own"));
    let main = mission_pak(ix, donor, detail)?;
    let intro = main.with_file_name(format!("{donor}_intro.pak.xbx"));
    let want = norm(&intro.to_string_lossy());
    let intro = ix
        .archives
        .iter()
        .find(|p| norm(&p.to_string_lossy()) == want);
    let mut table = None;
    for rel in [Some(main), intro].into_iter().flatten() {
        table = table.or(to.sounds_table(donor, &pristine_pak(backup, rel)?));
    }
    // Raw sounds, not an archive like the others, so the index leaves them out.
    // No mod changes them.
    let want = norm(&Mission::sounds_path(detail, donor).to_string_lossy());
    let p = game::files(&backup.data_dir)
        .map_err(io(&backup.data_dir))?
        .into_iter()
        .find(|p| {
            p.strip_prefix(&backup.data_dir)
                .is_ok_and(|p| norm(&p.to_string_lossy()) == want)
        })
        .ok_or_else(none)?;
    Ok((table.ok_or_else(none)?, fs::read(&p).map_err(io(&p))?))
}

/// Build the archives of every custom mission in `mods`: (path relative to
/// `data/`, contents, note).
fn build_missions(
    ix: &Index,
    backup: &Backup,
    mods: &[Mod],
) -> Result<Vec<(String, Vec<u8>, String)>> {
    let mut out = Vec::new();
    let mut owner: HashMap<&str, &str> = HashMap::new();
    for m in mods {
        for ms in &m.missions {
            if let Some(first) = owner.insert(&ms.id, &m.name) {
                return Err(Error::Format(format!(
                    "{first} and {} both add a mission called {}",
                    m.name, ms.id
                )));
            }
            let taken = format!("\\{}\\", ms.id);
            for a in &ix.archives {
                let rel = a.to_string_lossy();
                if norm(&rel).starts_with("missions")
                    && norm(&rel).contains(&taken)
                    && !backup.created.contains_key(&*rel)
                {
                    return Err(Error::Format(format!(
                        "{}: the game already has a mission called {}",
                        m.name, ms.id
                    )));
                }
            }
            for detail in mission::DETAIL_DIRS {
                let mut donor = match &ms.donor {
                    Some(d) => Some(donor_pak(ix, backup, d, detail)?),
                    None => None,
                };
                for a in m.assets.iter().filter(|a| a.mission == ms.id) {
                    let to = donor.as_mut().ok_or_else(|| {
                        Error::Format(format!("assets: {} needs an assets_from", ms.id))
                    })?;
                    a.copy(&asset_donor(ix, backup, a, detail)?, to, qbkey("mission"))?;
                }
                for t in m.textures.iter().filter(|t| t.0.mission == ms.id) {
                    let to = donor.as_mut().ok_or_else(|| {
                        Error::Format(format!("textures: {} needs an assets_from", ms.id))
                    })?;
                    t.copy(&asset_donor(ix, backup, &t.0, detail)?, to)?;
                }
                let sounds = match &ms.sounds {
                    Some(d) => Some(mission_sounds(ix, backup, ms, d, detail)?),
                    None => None,
                };
                let (table, sounds) = sounds.unzip();
                let mut files = vec![
                    (ms.pak_path(detail), ms.build_pak(donor.as_ref(), table)?),
                    (ms.text_pak_path(detail), ms.build_text_pak()?),
                ];
                files.extend(sounds.map(|d| (Mission::sounds_path(detail, &ms.id), d)));
                for (path, data) in files {
                    out.push((
                        path.to_string_lossy().to_string(),
                        data,
                        format!("{}: new", m.name),
                    ));
                }
            }
        }
    }
    Ok(out)
}

/// The archive `rel` in the working set, read from the game the first time.
fn open<'a>(
    data_dir: &Path,
    paks: &'a mut BTreeMap<PathBuf, Pak>,
    rel: &Path,
) -> Result<&'a mut Pak> {
    if !paks.contains_key(rel) {
        paks.insert(rel.to_path_buf(), game::read_pak(&data_dir.join(rel))?);
    }
    Ok(paks.get_mut(rel).unwrap())
}

/// More objects for the scenery of a stock mission.
fn add_scenery(pak: &mut Pak, g: &Geometry) -> Result<()> {
    type Add = fn(&Geometry, &[u8]) -> Result<Vec<u8>>;
    let ways: [(&str, Add); 2] = [
        (".geom", Geometry::add_to_geom),
        (".col", Geometry::add_to_col),
    ];
    for (kind, add) in ways {
        // The last is the mission's own, as in `Mission::build_pak`.
        let own = pak
            .entries
            .iter_mut()
            .rfind(|e| e.kind == qbkey(kind))
            .ok_or_else(|| Error::Format(format!("the mission has no {kind}")))?;
        own.data = add(g, &own.data)?;
    }
    Ok(())
}

/// Restore pristine files, then apply `mods` in order.
pub fn apply(game_dir: &Path, mods: &[Mod], dry_run: bool) -> Result<Vec<Change>> {
    let data_dir = game_dir.join("data");
    let mut backup = Backup::open(game_dir)?;
    if !dry_run {
        backup.restore()?;
    }
    let mut ix = Index::build(&data_dir)?;
    let missions = build_missions(&ix, &backup, mods)?;

    // Working set: loose files and archives, edited in memory.
    let mut loose: BTreeMap<PathBuf, QbFile> = BTreeMap::new();
    let mut paks: BTreeMap<PathBuf, Pak> = BTreeMap::new();
    let mut notes: BTreeMap<PathBuf, Vec<String>> = BTreeMap::new();

    // First, so that everything below can change them.
    for m in mods {
        for c in &m.cutscenes {
            for (to, pak) in c.copy(&ix, &backup)? {
                let taken = paks.contains_key(&to)
                    || (ix.archives.contains(&to)
                        && !backup.created.contains_key(&*to.to_string_lossy()));
                if taken {
                    return Err(Error::Format(format!(
                        "cutscene: there already is a {}",
                        to.display()
                    )));
                }
                // On a dry run the copy of an earlier apply is still there.
                if !ix.archives.contains(&to) {
                    for n in pak.entries.iter().filter_map(|e| e.name.as_deref()) {
                        ix.archived.entry(norm(n)).or_default().push(to.clone());
                    }
                    ix.archives.push(to.clone());
                }
                notes.insert(to.clone(), vec![format!("{}: copy of {}", m.name, c.donor)]);
                paks.insert(to, pak);
            }
        }
    }

    for m in mods {
        // Those for the mod's own missions are already in.
        let own = |a: &&Asset| m.missions.iter().any(|ms| ms.id == a.mission);
        for t in m.textures.iter().filter(|t| !own(&&t.0)) {
            let a = &t.0;
            if !m.scenery.iter().any(|(id, _)| *id == a.mission) {
                let (name, id) = (&m.name, &a.mission);
                return Err(Error::Format(format!(
                    "textures: {name} has no custom mission and no geometry.obj for {id}"
                )));
            }
            for detail in mission::DETAIL_DIRS {
                let donor = asset_donor(&ix, &backup, a, detail)?;
                let rel = mission_pak(&ix, &a.mission, detail)?;
                t.copy(&donor, open(&data_dir, &mut paks, rel)?)?;
            }
        }
        for (id, g) in &m.scenery {
            for detail in mission::DETAIL_DIRS {
                let rel = mission_pak(&ix, id, detail)?;
                add_scenery(open(&data_dir, &mut paks, rel)?, g)
                    .map_err(|e| Error::Format(format!("{}: geometry of {id}: {e}", m.name)))?;
                let n = g.names().count();
                notes
                    .entry(rel.clone())
                    .or_default()
                    .push(format!("{}: {n} object(s) of scenery", m.name));
            }
        }
        for a in m.assets.iter().filter(|a| !own(a)) {
            for detail in mission::DETAIL_DIRS {
                let donor = asset_donor(&ix, &backup, a, detail)?;
                let scene = m.cutscenes.iter().any(|c| c.name == a.mission);
                let (rel, group) = if scene {
                    let main = find_cutscene(&ix, detail, &a.mission).ok_or_else(|| {
                        Error::Format(format!("assets: {} has no main archive", a.mission))
                    })?;
                    (main, 0)
                } else {
                    (mission_pak(&ix, &a.mission, detail)?, qbkey("mission"))
                };
                let pak = open(&data_dir, &mut paks, rel)?;
                let n = a.copy(&donor, pak, group)?;
                notes
                    .entry(rel.clone())
                    .or_default()
                    .push(format!("{}: {n} file(s) from {}", m.name, a.donor));
            }
        }
        for path in &m.images {
            let want = norm(&format!("images\\{path}.img.xbx"));
            let file = game::files(&data_dir)
                .map_err(io(&data_dir))?
                .into_iter()
                .find(|f| {
                    f.strip_prefix(&data_dir)
                        .is_ok_and(|f| norm(&f.to_string_lossy()) == want)
                })
                .ok_or_else(|| Error::Format(format!("image: the game has no picture {path}")))?;
            let data = fs::read(&file).map_err(io(&file))?;
            for zones in ["zoneshi", "zoneslo"] {
                let rel = find_pak(&ix, zones, "global")
                    .ok_or_else(|| Error::Format("image: the game has no global archive".into()))?;
                let pak = open(&data_dir, &mut paks, rel)?;
                if add_image(pak, path, data.clone())? {
                    notes
                        .entry(rel.clone())
                        .or_default()
                        .push(format!("{}: picture {path}", m.name));
                }
            }
        }
        for x in &m.stretches {
            for (detail, track) in ["hi", "lo"]
                .iter()
                .flat_map(|d| x.tracks.iter().map(move |t| (d, t)))
            {
                let bad =
                    |why: &str| Error::Format(format!("stretch: {} {}: {why}", x.cutscene, track));
                let mut found = false;
                for rel in x.archives(&ix, detail) {
                    if !paks.contains_key(rel) {
                        let pk = game::read_pak(&data_dir.join(rel))?;
                        if !pk.entries.iter().any(|e| e.name_a == qbkey(track)) {
                            continue;
                        }
                        paks.insert(rel.clone(), pk);
                    }
                    let pak = paks.get_mut(rel).unwrap();
                    let Some(e) = pak.entries.iter_mut().find(|e| e.name_a == qbkey(track)) else {
                        continue;
                    };
                    stretch_camera(&mut e.data, x.factor)
                        .ok_or_else(|| bad("not a camera track"))?;
                    found = true;
                    notes
                        .entry(rel.clone())
                        .or_default()
                        .push(format!("{}: {track} {}x as long", m.name, x.factor));
                }
                if !found {
                    return Err(bad("the game has no such track"));
                }
            }
        }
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
                let pak = open(&data_dir, &mut paks, &rel)?;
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

    register_sizes(&data_dir, &ix, mods, &mut loose, &mut paks, &mut notes)?;

    let mut copies = Vec::new();
    for m in mods {
        for w in &m.weapons {
            for detail in ["hi", "lo"] {
                let (from, to) = w.archives(&ix, detail)?;
                if ix.archives.contains(&to) && !backup.created.contains_key(&*to.to_string_lossy())
                {
                    return Err(Error::Format(format!(
                        "weapon: the game already has {}",
                        to.display()
                    )));
                }
                let mut pak = pristine_pak(&backup, from)?;
                w.rename(&mut pak)?;
                let note = format!("{}: copy of {}", m.name, from.display());
                copies.push((to, pak.write()?.0, note));
            }
        }
        for f in &m.folders {
            for detail in mission::DETAIL_DIRS {
                for (from, to) in f.archives(&ix, detail)? {
                    if ix.archives.contains(&to)
                        && !backup.created.contains_key(&*to.to_string_lossy())
                    {
                        return Err(Error::Format(format!(
                            "folder: the game already has {}",
                            to.display()
                        )));
                    }
                    // On a dry run the copy of an earlier apply is still there.
                    paks.remove(&to);
                    let (data, pab) = match paks.get(&from) {
                        Some(p) => p.write()?,
                        None => pristine_pak(&backup, &from)?.write()?,
                    };
                    let note = format!("{}: copy of {}", m.name, from.display());
                    if let Some(pab) = pab {
                        copies.push((game::pab_path(&to), pab, note.clone()));
                    }
                    copies.push((to, data, note));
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
    let copies = copies
        .into_iter()
        .map(|(rel, data, note)| (rel.to_string_lossy().to_string(), data, note));
    for (rel, data, detail) in missions.into_iter().chain(copies) {
        if !dry_run {
            backup.write(&rel, &data)?;
        }
        changes.push(Change { file: rel, detail });
    }
    if !dry_run {
        backup.mods = mods.iter().map(|m| m.name.clone()).collect();
        backup.save()?;
    }
    Ok(changes)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn stretch_a_camera() {
        // Two rotation keys, one position key, one event.
        let mut ska = vec![0u8; 44 + 16 * 4];
        ska[8..12].copy_from_slice(&2.5f32.to_le_bytes());
        ska[13] = 1;
        ska[14] = 2;
        ska[16] = 1;
        ska[18] = 1;
        for (i, frame) in [0u32, 150, 0, 149].iter().enumerate() {
            let at = 44 + 16 * i;
            ska[at..at + 4].copy_from_slice(&frame.to_le_bytes());
            ska[at + 4..at + 16].fill(7);
        }
        let old = ska.clone();
        stretch_camera(&mut ska, 5).unwrap();
        assert_eq!(ska[8..12], 12.5f32.to_le_bytes());
        for (i, frame) in [0u32, 750, 0, 745].iter().enumerate() {
            let at = 44 + 16 * i;
            assert_eq!(ska[at..at + 4], frame.to_le_bytes());
            assert_eq!(ska[at + 4..at + 16], old[at + 4..at + 16]);
        }
        // Anything else is left alone.
        ska.pop();
        let old = ska.clone();
        assert!(stretch_camera(&mut ska, 5).is_none());
        assert_eq!(ska, old);
        assert!(stretch_camera(&mut [], 5).is_none());
    }

    #[test]
    fn image_goes_after_the_others() {
        let entry = |kind, name| Entry {
            kind: qbkey(kind),
            name_a: qbkey(name),
            pak_a: 0,
            name_b: 0,
            pak_b: 0,
            flags: 0,
            name: None,
            data: vec![1],
        };
        let mut pak = Pak {
            entries: vec![entry(".img", "one"), entry(".mdl", "two")],
            last: entry("last", "last"),
            split: false,
            table_pad: Vec::new(),
        };
        assert!(add_image(&mut pak, "pausenew/Inventory\\Three", vec![3]).unwrap());
        assert!(!add_image(&mut pak, "three", vec![4]).unwrap());
        assert_eq!(pak.entries.len(), 3);
        assert_eq!(pak.entries[1].name_a, qbkey("three"));
        assert_eq!(pak.entries[1].data, [3]);
        pak.entries.retain(|e| e.kind != qbkey(".img"));
        assert!(add_image(&mut pak, "three", vec![3]).is_err());
    }

    #[test]
    fn weapon_gets_ids_of_its_own() {
        let w = Weapon::parse(" colt1855 rifle sharpshoot02").unwrap();
        for bad in ["", "a rifle", "a rifle b c", "../a rifle b"] {
            assert!(Weapon::parse(bad).is_none(), "{bad}");
        }
        let entry = |kind, name_a, pak_b| Entry {
            kind,
            name_a,
            pak_a: 0,
            name_b: 0,
            pak_b,
            flags: 0,
            name: None,
            data: vec![1],
        };
        let mut pak = Pak {
            entries: vec![entry(1, 5, 0), entry(qbkey(".skin"), 6, 5)],
            last: entry(qbkey("last"), 0, 0),
            split: false,
            table_pad: Vec::new(),
        };
        w.rename(&mut pak).unwrap();
        let [textures, model] = &pak.entries[..] else {
            panic!()
        };
        assert_eq!(
            model.name_a,
            qbkey("models\\weapons\\FP_colt1855\\FP_colt1855.skin")
        );
        assert_eq!(model.pak_b, textures.name_a);
        assert_ne!(textures.name_a, 5);
        pak.entries.pop();
        assert!(w.rename(&mut pak).is_err());
    }

    #[test]
    fn folder_line() {
        let f = Folder::parse(" m_intro m").unwrap();
        assert_eq!((f.mission.as_str(), f.folder.as_str()), ("m_intro", "m"));
        for bad in ["", "m_intro", "m_intro m x", "m_intro ../m", "m_intro a/b"] {
            assert!(Folder::parse(bad).is_none(), "{bad}");
        }
    }

    #[test]
    fn stretch_line() {
        let s = Stretch::parse(" ss_outro 5 CAM_0 CAM_1").unwrap();
        assert_eq!((s.cutscene.as_str(), s.factor), ("ss_outro", 5));
        assert_eq!(s.tracks, ["CAM_0", "CAM_1"]);
        for bad in [
            "",
            "ss_outro",
            "ss_outro 5",
            "ss_outro 0 CAM_0",
            "ss_outro CAM_0 5",
        ] {
            assert!(Stretch::parse(bad).is_none(), "{bad}");
        }
    }
}
