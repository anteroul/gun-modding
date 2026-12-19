//! Round-trip tests against a real game install. Run with
//! `GUN_DIR=/path/to/GUN cargo test -- --ignored`.

use std::path::{Path, PathBuf};

use gunfmt::pak::Pak;

fn game_dir() -> Option<PathBuf> {
    let dir = PathBuf::from(std::env::var_os("GUN_DIR")?);
    dir.join("data").is_dir().then_some(dir)
}

fn walk(dir: &Path, out: &mut Vec<PathBuf>) {
    for e in std::fs::read_dir(dir).unwrap().flatten() {
        let p = e.path();
        if p.is_dir() {
            walk(&p, out);
        } else {
            out.push(p);
        }
    }
}

/// Sound banks under `sounds*/pak/` share the extension but are a different format.
pub fn is_archive(p: &Path) -> bool {
    let s = p.to_string_lossy().to_ascii_lowercase().replace('\\', "/");
    s.ends_with(".pak.xbx") && !(s.contains("/sounds") && s.contains("/pak/"))
}

#[test]
#[ignore]
fn all_paks_rebuild_identically() {
    let Some(dir) = game_dir() else {
        eprintln!("GUN_DIR not set, skipping");
        return;
    };
    let mut files = Vec::new();
    walk(&dir.join("data"), &mut files);
    files.sort();
    let (mut ok, mut bad) = (0, Vec::new());
    for p in files.iter().filter(|p| is_archive(p)) {
        let pak = std::fs::read(p).unwrap();
        let pab_path = p.with_file_name(
            p.file_name()
                .unwrap()
                .to_string_lossy()
                .replace(".pak.", ".pab."),
        );
        let pab = std::fs::read(&pab_path).ok();
        let parsed = match Pak::parse(&pak, pab.as_deref()) {
            Ok(x) => x,
            Err(e) => {
                bad.push(format!("{}: parse: {e}", p.display()));
                continue;
            }
        };
        let (a, b) = parsed.write().unwrap();
        if a == pak && b == pab {
            ok += 1;
        } else {
            let at = a.iter().zip(&pak).position(|(x, y)| x != y);
            bad.push(format!(
                "{}: differs (pak {} vs {}, first diff {:x?})",
                p.display(),
                a.len(),
                pak.len(),
                at
            ));
        }
    }
    eprintln!("{ok} identical, {} failed", bad.len());
    for b in bad.iter().take(20) {
        eprintln!("  {b}");
    }
    assert!(bad.is_empty());
}

/// Every QB file in the game: loose files plus archive members.
fn all_qbs(dir: &Path) -> Vec<(String, Vec<u8>)> {
    let mut files = Vec::new();
    walk(&dir.join("data"), &mut files);
    files.sort();
    let mut out = Vec::new();
    let mut seen = std::collections::HashSet::new();
    let is_qb = |d: &[u8]| d.len() >= 28 && d[8..28] == gunfmt::qb::MAGIC;
    for p in &files {
        let name = p.to_string_lossy().to_string();
        if name.contains(".pab.") {
            continue;
        }
        let data = std::fs::read(p).unwrap();
        if is_archive(p) {
            let pab = std::fs::read(
                p.with_file_name(
                    p.file_name()
                        .unwrap()
                        .to_string_lossy()
                        .replace(".pak.", ".pab."),
                ),
            )
            .ok();
            let Ok(pak) = Pak::parse(&data, pab.as_deref()) else {
                continue;
            };
            for e in pak.entries {
                if is_qb(&e.data) && seen.insert(e.data.clone()) {
                    out.push((format!("{name}:{}", e.name.unwrap_or_default()), e.data));
                }
            }
        } else if is_qb(&data) && seen.insert(data.clone()) {
            out.push((name, data));
        }
    }
    out
}

#[test]
#[ignore]
fn all_qbs_rebuild_identically() {
    let Some(dir) = game_dir() else { return };
    let qbs = all_qbs(&dir);
    let mut bad = Vec::new();
    let (mut scripts, mut lz_same, mut lz_diff) = (0, 0, 0);
    for (name, data) in &qbs {
        match gunfmt::qb::QbFile::parse(data) {
            Ok(q) => {
                let mut q2 = q.clone();
                for it in &mut q2.items {
                    if let gunfmt::qb::Value::Script(s) = &mut it.value {
                        scripts += 1;
                        let stored = s.stored.take().unwrap();
                        let c = gunfmt::lzss::compress(&s.body);
                        let ours = if c.len() >= s.body.len() {
                            s.body.clone()
                        } else {
                            c
                        };
                        if ours == stored {
                            lz_same += 1
                        } else {
                            lz_diff += 1
                        }
                        s.stored = Some(stored);
                    }
                }
                if &q.write() != data {
                    bad.push(format!("{name}: rebuild differs"));
                }
            }
            Err(e) => bad.push(format!("{name}: {e}")),
        }
    }
    eprintln!("{} QB files, {} failed; {scripts} scripts, compressor identical on {lz_same}, differs on {lz_diff}", qbs.len(), bad.len());
    for b in bad.iter().take(20) {
        eprintln!("  {b}");
    }
    assert!(bad.is_empty());
}
