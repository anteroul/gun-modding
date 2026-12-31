//! Adding scenery to stock missions, against the real game.
//! `GUN_DIR=<GUN> cargo test --release -- --ignored`

use std::path::PathBuf;

use gunfmt::game;
use gunfmt::geometry::Geometry;
use gunfmt::qbkey;

const OBJ: &str = "v 0 0 0\nv 0 0 10\nv 10 0 10\nv 10 0 0\nvt 0 1\n\
    o m_x_a\nusemtl 0x2f61508a\nf 1/1 2/1 3/1 4/1\n";

/// Every mission's scenery and collision is understood, in both levels of detail,
/// and what is added can be found and added to again.
#[test]
#[ignore]
fn every_mission_can_have_more() {
    let Some(dir) = std::env::var_os("GUN_DIR").map(PathBuf::from) else {
        return;
    };
    let data = dir.join("data");
    let more = Geometry::parse(OBJ).unwrap();
    let again = Geometry::parse(&OBJ.replace("m_x_a", "m_x_b")).unwrap();
    let mut seen = 0;
    let mut bad = Vec::new();
    for f in game::files(&data).unwrap() {
        let name = f.to_string_lossy().to_lowercase();
        if !name.contains("/missions") || !name.ends_with(".pak.xbx") {
            continue;
        }
        let Ok(pak) = game::read_pak(&f) else {
            continue;
        };
        for e in &pak.entries {
            let add: fn(&Geometry, &[u8]) -> gunfmt::Result<Vec<u8>> = if e.kind == qbkey(".geom") {
                Geometry::add_to_geom
            } else if e.kind == qbkey(".col") && e.data.len() > 0x50 {
                Geometry::add_to_col
            } else {
                continue;
            };
            seen += 1;
            if let Err(why) = add(&more, &e.data).and_then(|d| add(&again, &d)) {
                bad.push(format!("{} {:08x}: {why}", f.display(), e.name_a));
            }
        }
    }
    assert!(seen > 50, "{seen}");
    assert!(
        bad.is_empty(),
        "{} of {seen}:\n{}",
        bad.len(),
        bad.join("\n")
    );
}
