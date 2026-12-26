//! Loads every character of a real game install. Run with
//! `GUN_DIR=/path/to/GUN cargo test --release -- --ignored`.

use std::path::PathBuf;

use gunfmt::character::{Catalog, Group};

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
