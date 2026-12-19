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
