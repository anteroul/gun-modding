//! Round-trip tests against a real game install. Run with
//! `GUN_DIR=/path/to/GUN cargo test --release -- --ignored`.

use std::collections::HashSet;
use std::path::PathBuf;

use gunfmt::game::{self, is_archive, is_qb};
use gunfmt::pak::Pak;
use gunfmt::qb::{QbFile, Value};

fn game_dir() -> Option<PathBuf> {
    let dir = PathBuf::from(std::env::var_os("GUN_DIR")?);
    dir.join("data").is_dir().then_some(dir)
}

#[test]
#[ignore]
fn all_paks_rebuild_identically() {
    let Some(dir) = game_dir() else { return };
    let (mut ok, mut bad) = (0, Vec::new());
    for p in game::files(&dir.join("data"))
        .unwrap()
        .iter()
        .filter(|p| is_archive(p))
    {
        let pak = std::fs::read(p).unwrap();
        let pab = std::fs::read(game::pab_path(p)).ok();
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
            bad.push(format!("{}: differs", p.display()));
        }
    }
    eprintln!("paks: {ok} identical, {} failed", bad.len());
    for b in bad.iter().take(20) {
        eprintln!("  {b}");
    }
    assert!(bad.is_empty());
}

/// Every QB file in the game: loose files plus archive members.
fn all_qbs(dir: &std::path::Path) -> Vec<(String, Vec<u8>)> {
    let mut out = Vec::new();
    let mut seen = HashSet::new();
    for p in game::files(&dir.join("data")).unwrap() {
        let name = p.to_string_lossy().to_string();
        if name.contains(".pab.") {
            continue;
        }
        if is_archive(&p) {
            let Ok(pak) = game::read_pak(&p) else {
                continue;
            };
            for e in pak.entries {
                if is_qb(&e.data) && seen.insert(e.data.clone()) {
                    out.push((format!("{name}:{}", e.name.unwrap_or_default()), e.data));
                }
            }
        } else {
            let data = std::fs::read(&p).unwrap();
            if is_qb(&data) && seen.insert(data.clone()) {
                out.push((name, data));
            }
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
    let (mut scripts, mut lz_same) = (0, 0);
    for (name, data) in &qbs {
        match QbFile::parse(data) {
            Ok(q) => {
                for it in &q.items {
                    if let Value::Script(s) = &it.value {
                        scripts += 1;
                        let c = gunfmt::lzss::compress(&s.body);
                        let ours = if c.len() >= s.body.len() {
                            s.body.clone()
                        } else {
                            c
                        };
                        lz_same += (Some(&ours) == s.stored.as_ref()) as usize;
                    }
                }
                if &q.write() != data {
                    bad.push(format!("{name}: rebuild differs"));
                }
            }
            Err(e) => bad.push(format!("{name}: {e}")),
        }
    }
    eprintln!(
        "{} QB files, {} failed; compressor identical on {lz_same}/{scripts} scripts",
        qbs.len(),
        bad.len()
    );
    for b in bad.iter().take(20) {
        eprintln!("  {b}");
    }
    assert!(bad.is_empty());
    assert_eq!(lz_same, scripts);
}

#[test]
#[ignore]
fn all_qbs_survive_decompile_compile() {
    let Some(dir) = game_dir() else { return };
    let syms = game::build_symbols(&dir).unwrap();
    let qbs = all_qbs(&dir);
    let mut bad = Vec::new();
    let mut raw = 0;
    for (name, data) in &qbs {
        let q = QbFile::parse(data).unwrap();
        let mut d = gunfmt::text::Decompiler::new(&syms);
        let text = d.decompile(&q);
        raw += d.raw_scripts;
        match gunfmt::text::compile(&text) {
            Ok(q2) => {
                // Compare bytes with freshly compressed scripts.
                let mut q1 = q.clone();
                for it in &mut q1.items {
                    if let Value::Script(s) = &mut it.value {
                        s.stored = None;
                    }
                }
                if q2.write() != q1.write() {
                    let first = q1.items.iter().zip(&q2.items).position(|(a, b)| a != b);
                    bad.push(format!("{name}: differs at item {first:?}"));
                }
            }
            Err(e) => bad.push(format!("{name}: compile: {e}")),
        }
    }
    eprintln!(
        "{} QB files through text, {} failed, {raw} scripts written raw",
        qbs.len(),
        bad.len()
    );
    for b in bad.iter().take(20) {
        eprintln!("  {b}");
    }
    assert!(bad.is_empty());
}

/// Print why scripts fall back to raw (diagnostics, not an assertion).
#[test]
#[ignore]
fn raw_script_reasons() {
    let Some(dir) = game_dir() else { return };
    let syms = game::build_symbols(&dir).unwrap();
    let d = gunfmt::text::Decompiler::new(&syms);
    let mut reasons = std::collections::BTreeMap::<String, (usize, String)>::new();
    for (_, data) in all_qbs(&dir) {
        for it in QbFile::parse(&data).unwrap().items {
            if let Value::Script(s) = it.value {
                if let Err(e) = d.script_text(&s.body) {
                    let key: String = e.split(['\n', ':']).take(1).collect::<String>()
                        + &e.lines()
                            .next()
                            .unwrap_or("")
                            .chars()
                            .take(60)
                            .collect::<String>()
                            .split(" at ")
                            .next()
                            .unwrap_or("")
                            .to_string();
                    let ent = reasons.entry(key).or_insert((0, e.clone()));
                    ent.0 += 1;
                    if e.len() < ent.1.len() {
                        ent.1 = e;
                    }
                }
            }
        }
    }
    for (k, (n, ex)) in reasons {
        eprintln!(
            "==== {n} x {k}\n{}\n",
            ex.chars().take(1500).collect::<String>()
        );
    }
}
