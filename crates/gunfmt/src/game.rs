//! Helpers for working with a game install.

use std::fs;
use std::io;
use std::path::{Path, PathBuf};

use crate::checksum::qbkey;
use crate::dbg::Symbols;
use crate::pak::Pak;

pub fn walk(dir: &Path, out: &mut Vec<PathBuf>) -> io::Result<()> {
    for e in fs::read_dir(dir)? {
        let p = e?.path();
        if p.is_dir() {
            walk(&p, out)?;
        } else {
            out.push(p);
        }
    }
    Ok(())
}

/// All files under `dir`, sorted.
pub fn files(dir: &Path) -> io::Result<Vec<PathBuf>> {
    let mut v = Vec::new();
    walk(dir, &mut v)?;
    v.sort();
    Ok(v)
}

/// The `.pab.xbx` path paired with a `.pak.xbx`.
pub fn pab_path(pak: &Path) -> PathBuf {
    let name = pak.file_name().unwrap_or_default().to_string_lossy();
    pak.with_file_name(name.replace(".pak.", ".pab.").replace(".PAK.", ".PAB."))
}

/// Whether `p` is a PAK archive. Sound banks under `sounds*/pak/` share the
/// extension but are a different format.
pub fn is_archive(p: &Path) -> bool {
    let s = p.to_string_lossy().to_ascii_lowercase().replace('\\', "/");
    s.ends_with(".pak.xbx") && !(s.contains("/sounds") && s.contains("/pak/"))
}

pub fn read_pak(path: &Path) -> crate::Result<Pak> {
    let data =
        fs::read(path).map_err(|e| crate::Error::Format(format!("{}: {e}", path.display())))?;
    let pab = fs::read(pab_path(path)).ok();
    Pak::parse(&data, pab.as_deref())
}

pub fn is_qb(data: &[u8]) -> bool {
    data.len() >= 28 && data[8..28] == crate::qb::MAGIC
}

/// The name hashed into each QB item's file id: `c:\gun\data\<path>`
/// without the platform `.xbx` suffix.
pub fn file_id_name(rel_path: &str) -> String {
    let p = rel_path.replace('/', "\\");
    let p = p
        .strip_suffix(".xbx")
        .or_else(|| p.strip_suffix(".XBX"))
        .unwrap_or(&p);
    format!("c:\\gun\\data\\{p}")
}

/// Collect every name the game ships: `.dbg` files (loose and inside
/// archives) plus archive member paths.
pub fn build_symbols(game_dir: &Path) -> io::Result<Symbols> {
    let mut syms = Symbols::new();
    for f in files(&game_dir.join("data"))? {
        let name = f.to_string_lossy().to_ascii_lowercase();
        if name.ends_with(".dbg") {
            syms.add_dbg(&String::from_utf8_lossy(&fs::read(&f)?));
        } else if is_archive(&f) {
            let Ok(p) = read_pak(&f) else { continue };
            for e in p.entries.iter().filter(|e| e.kind == qbkey(".dbg")) {
                syms.add_dbg(&String::from_utf8_lossy(&e.data));
            }
            for n in p.entries.iter().filter_map(|e| e.name.as_deref()) {
                syms.insert_name(n);
                syms.insert_name(&file_id_name(n));
            }
        }
    }
    Ok(syms)
}
