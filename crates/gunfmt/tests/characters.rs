//! Loads every character of a real game install. Run with
//! `GUN_DIR=/path/to/GUN cargo test --release -- --ignored`.

use std::path::PathBuf;

use gunfmt::character::{Catalog, Group};
use gunfmt::model;

#[test]
#[ignore]
fn all_characters_load() {
    let Some(dir) = std::env::var_os("GUN_DIR").map(PathBuf::from) else {
        return;
    };
    if !dir.join("data").is_dir() {
        return;
    }
    let cat = Catalog::load(&dir).unwrap();
    let mut bad = Vec::new();
    let mut untextured = Vec::new();
    for c in &cat.characters {
        for part in c.slots.iter().flatten().flatten() {
            let model = match cat.load_part(part) {
                Ok(m) => m,
                Err(e) => {
                    bad.push(format!("{}: {e}", c.name));
                    continue;
                }
            };
            if model.skin.meshes.iter().all(|m| m.indices.is_empty()) {
                bad.push(format!("{}: nothing to draw", c.name));
            }
            for m in &model.skin.meshes {
                let len = |n: [f32; 3]| n.iter().map(|x| x * x).sum::<f32>().sqrt();
                if m.vertices
                    .iter()
                    .any(|v| (len(v.normal) - 1.0).abs() > 0.15)
                {
                    bad.push(format!("{}: bad normals", c.name));
                }
                let texture = model.skin.materials[m.material].texture;
                if !model.textures.iter().any(|t| t.name == texture) {
                    untextured.push(c.name.clone());
                }
            }
        }
    }
    assert!(bad.is_empty(), "{bad:#?}");
    // Three uniforms have one quad, on the scabbard, that names no texture.
    untextured.dedup();
    assert!(untextured.len() <= 3, "{untextured:#?}");

    let count = |g| cat.characters.iter().filter(|c| c.group == g).count();
    println!(
        "{} people, {} animals, {} in cutscenes, {} unused, {} missing",
        count(Group::People),
        count(Group::Animals),
        count(Group::Cutscene),
        count(Group::Unused),
        cat.missing.len()
    );
    assert!(cat.characters.iter().any(|c| c.name == "Jenny"));
}

/// Every model can be moved up, at both levels of detail.
#[test]
#[ignore]
fn all_models_can_be_raised() {
    let Some(dir) = std::env::var_os("GUN_DIR").map(PathBuf::from) else {
        return;
    };
    let mut count = [0, 0];
    let mut bad = Vec::new();
    for p in gunfmt::game::files(&dir.join("data")).unwrap_or_default() {
        let path = p.to_string_lossy().to_lowercase();
        let lo = ["missionslo", "zoneslo", "cutsceneslo"]
            .iter()
            .any(|f| path.contains(f));
        let hi = ["missionshi", "zoneshi", "cutsceneshi"]
            .iter()
            .any(|f| path.contains(f));
        if !gunfmt::game::is_archive(&p) || !(lo || hi) {
            continue;
        }
        for e in gunfmt::game::read_pak(&p).unwrap().entries {
            if e.kind != gunfmt::qbkey(".skin") {
                continue;
            }
            count[usize::from(lo)] += 1;
            let mut up = e.data.clone();
            if let Err(why) = model::raise(&mut up, 10.0) {
                bad.push(format!("{path} {:#x}: {why}", e.name_a));
                continue;
            }
            // Only the higher level can be read back.
            if lo {
                continue;
            }
            let ys = |d: &[u8]| -> Vec<f32> {
                let skin = model::Skin::parse(d).unwrap();
                let vertices = skin.meshes.iter().flat_map(|m| &m.vertices);
                vertices.map(|v| v.pos[1]).collect()
            };
            let (old, new) = (ys(&e.data), ys(&up));
            if old.len() != new.len()
                || old
                    .iter()
                    .zip(&new)
                    .any(|(a, b)| (b - a - 10.0).abs() > 0.01)
            {
                bad.push(format!("{path} {:#x}: moved wrong", e.name_a));
            }
        }
    }
    println!("{} models, {} in low detail", count[0], count[1]);
    assert!(
        bad.is_empty(),
        "{} bad: {:#?}",
        bad.len(),
        &bad[..bad.len().min(20)]
    );
}
