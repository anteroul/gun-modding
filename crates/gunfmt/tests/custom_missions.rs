//! Applying and restoring custom missions, on a tiny made-up game folder.

use std::fs;
use std::path::{Path, PathBuf};

use gunfmt::modding::{self, Backup};
use gunfmt::pak::{last_key, Entry, Pak};
use gunfmt::qb::{QbFile, Value};
use gunfmt::{game, qbkey, text};

struct Dir(PathBuf);

impl Dir {
    fn new(name: &str) -> Dir {
        let d = std::env::temp_dir().join(format!("gunfmt-{name}-{}", std::process::id()));
        let _ = fs::remove_dir_all(&d);
        fs::create_dir_all(&d).unwrap();
        Dir(d)
    }
    fn put(&self, path: &str, data: impl AsRef<[u8]>) {
        let p = self.0.join(path);
        fs::create_dir_all(p.parent().unwrap()).unwrap();
        fs::write(p, data).unwrap();
    }
    fn mods(&self, names: &[&str]) -> Vec<PathBuf> {
        names.iter().map(|n| self.0.join("mods").join(n)).collect()
    }
}

impl Drop for Dir {
    fn drop(&mut self) {
        let _ = fs::remove_dir_all(&self.0);
    }
}

const LINKS: &str = "data/scripts/game/mission.qb.xbx";

/// A game with one mission (m_stock), the loader, and two mission mods.
fn setup(name: &str) -> Dir {
    let d = Dir::new(name);
    let links = text::compile("missionlinks = { m_stock = { text = \"STOCK\" } }").unwrap();
    d.put(LINKS, links.write());
    let entry = |kind, data: &[u8]| Entry {
        kind,
        name_a: 0x1234,
        pak_a: 0,
        name_b: 0,
        pak_b: 0,
        flags: 0,
        name: None,
        data: data.to_vec(),
    };
    let stock = Pak {
        entries: vec![
            // The donor's table of node prefixes, which must not be copied.
            entry(0xa7de_a591, b"prefixes"),
            entry(qbkey(".geom"), b"geometry"),
            // A model's own script comes along, though it has a name.
            Entry {
                flags: 0x20,
                name: Some("models\\car.qb.xbx".to_string()),
                ..entry(qbkey(".mqb"), b"car")
            },
        ],
        last: entry(last_key(), &Pak::standard_trailer()),
        split: false,
        table_pad: Vec::new(),
    };
    for detail in ["missionshi", "missionslo"] {
        d.put(
            &format!("data/{detail}/M_Stock/m_stock.pak.xbx"),
            stock.write().unwrap().0,
        );
    }
    d.put(
        "mods/custom-missions/scripts/game/mission.q",
        "custom_missions_list = [ ]",
    );
    for m in ["one", "two"] {
        d.put(
            &format!("mods/{m}/mod.txt"),
            "Test\nrequires: custom-missions\n",
        );
        let dir = format!("mods/{m}/custom/m_{m}");
        d.put(
            &format!("{dir}/mission.q"),
            format!("mission = {{ text = \"{m}\" start_zone = \"z\" assets_from = \"m_stock\" }}"),
        );
        d.put(
            &format!("{dir}/nodes.q"),
            format!("nodes = [ {{ name = m_{m}_start }} ]"),
        );
        d.put(
            &format!("{dir}/scripts.q"),
            format!("m_{m}_checkpoints = {{ a = {{ run = go }} }}\nscript go\nendscript\n"),
        );
    }
    d
}

fn snapshot(dir: &Path) -> Vec<(PathBuf, Vec<u8>)> {
    game::files(dir)
        .unwrap()
        .into_iter()
        .map(|p| (p.clone(), fs::read(p).unwrap()))
        .collect()
}

fn global(q: &QbFile, name: &str) -> Option<Value> {
    let i = q.items.iter().find(|i| i.name == qbkey(name))?;
    Some(i.value.clone())
}

#[test]
fn apply_and_restore() {
    let d = setup("apply");
    let before = snapshot(&d.0.join("data"));
    let mods = modding::load_all(&d.mods(&["one", "two"])).unwrap();
    let order: Vec<_> = mods.iter().map(|m| m.name.as_str()).collect();
    assert_eq!(order, ["custom-missions", "one", "two"]);
    assert!(modding::conflicts(&mods).is_empty());

    modding::apply(&d.0, &mods, true).unwrap();
    assert_eq!(snapshot(&d.0.join("data")), before, "dry run wrote files");

    // Twice: the second time starts over from the originals.
    for _ in 0..2 {
        modding::apply(&d.0, &mods, false).unwrap();
        let q = QbFile::parse(&fs::read(d.0.join(LINKS)).unwrap()).unwrap();
        let Some(Value::Array(list)) = global(&q, "custom_missions_list") else {
            panic!()
        };
        assert_eq!(list.items.len(), 2);
        let Some(Value::Struct(links)) = global(&q, "missionlinks") else {
            panic!()
        };
        let keys: Vec<u32> = links.items.iter().map(|(k, _)| *k).collect();
        assert_eq!(keys, ["m_stock", "m_one", "m_two"].map(qbkey));
    }
    // An unlisted one is a mission like the others, but not in the menus.
    let m = d.0.join("mods/two/custom/m_two/mission.q");
    let listed = fs::read_to_string(&m).unwrap();
    fs::write(&m, listed.replace("text", "unlisted text")).unwrap();
    let some = modding::load_all(&d.mods(&["one", "two"])).unwrap();
    modding::apply(&d.0, &some, false).unwrap();
    let q = QbFile::parse(&fs::read(d.0.join(LINKS)).unwrap()).unwrap();
    match (
        global(&q, "custom_missions_list"),
        global(&q, "missionlinks"),
    ) {
        (Some(Value::Array(list)), Some(Value::Struct(links))) => {
            assert_eq!((list.items.len(), links.items.len()), (1, 3))
        }
        _ => panic!(),
    }
    // Still fine while the missions are installed.
    modding::apply(&d.0, &mods, true).unwrap();

    let p = game::read_pak(&d.0.join("data/missionshi/m_one/m_one.pak.xbx")).unwrap();
    assert_eq!(p.entries[0].data, b"geometry");
    assert_eq!(p.entries[1].data, b"car");
    let member = |n: &str| {
        let i = p.find(&format!("missions\\m_one\\{n}.qb.xbx")).unwrap();
        QbFile::parse(&p.entries[i].data).unwrap()
    };
    for n in ["", "_SortedNames", "_SortedIndices"] {
        assert!(global(&member("m_one"), &format!("m_one_NodeArray{n}")).is_some());
    }
    for n in ["m_one_INIT", "m_one_DEINIT", "m_one_startup", "go"] {
        assert!(global(&member("m_one_scripts"), n).is_some(), "{n}");
    }
    assert!(d
        .0
        .join("data/missionslo/m_two/m_two_text.pak.xbx")
        .is_file());

    let (_, skipped) = Backup::open(&d.0).unwrap().restore().unwrap();
    assert_eq!(skipped, 0);
    assert_eq!(snapshot(&d.0.join("data")), before);
    assert!(!d.0.join("data/missionshi/m_one").exists());
    assert!(!d.0.join(modding::BACKUP_DIR).exists());
}

#[test]
fn mistakes_are_reported() {
    let d = setup("mistakes");
    let err = |mods: &[&str]| match modding::load_all(&d.mods(mods)) {
        Err(e) => e.to_string(),
        Ok(m) => modding::apply(&d.0, &m, true).err().unwrap().to_string(),
    };

    d.put("mods/a/mod.txt", "A\nrequires: nothing\n");
    d.put("mods/a/scripts/game/mission.q", "x = 1");
    assert!(err(&["a"]).contains("requires the mod nothing"));

    d.put("mods/a/mod.txt", "A\nrequires: b\n");
    d.put("mods/b/mod.txt", "B\nrequires: a\n");
    d.put("mods/b/scripts/game/mission.q", "x = 2");
    assert!(err(&["a"]).contains("require each other"));

    // Nothing in it at all, but nothing but a list of others is fine
    d.put("mods/a/mod.txt", "A");
    fs::remove_file(d.0.join("mods/a/scripts/game/mission.q")).unwrap();
    assert!(err(&["a"]).contains("no .q patch files"));
    d.put("mods/a/mod.txt", "A\nrequires: custom-missions\n");
    let mods = modding::load_all(&d.mods(&["a"])).unwrap();
    assert_eq!(mods.len(), 2);

    // No loader
    d.put("mods/one/mod.txt", "One");
    assert!(err(&["one"]).contains("requires: custom-missions"));

    // Same mission twice, and one the game already has
    let copy = |from: &str, to: &str| {
        for f in ["mission.q", "nodes.q", "scripts.q"] {
            let src = fs::read(d.0.join("mods").join(from).join(f)).unwrap();
            let src = String::from_utf8(src).unwrap();
            d.put(
                &format!("mods/{to}/{f}"),
                src.replace("m_two_", &format!("{}_", to.rsplit('/').next().unwrap())),
            );
        }
        d.put(
            &format!("mods/{}/mod.txt", to.split('/').next().unwrap()),
            "X\nrequires: custom-missions\n",
        );
    };
    copy("two/custom/m_two", "dup/custom/m_two");
    assert!(err(&["two", "dup"]).contains("both add a mission called m_two"));
    copy("two/custom/m_two", "taken/custom/m_stock");
    assert!(err(&["taken"]).contains("already has a mission called m_stock"));
}

#[test]
fn conflicts_are_named() {
    let d = setup("conflicts");
    for m in ["a", "b"] {
        d.put(
            &format!("mods/{m}/scripts/game/mission.q"),
            "Some_Value = 1",
        );
    }
    let mods = modding::load_all(&d.mods(&["a", "b"])).unwrap();
    let c = modding::conflicts(&mods);
    assert_eq!(c.len(), 1);
    assert!(c[0].contains("a and b both replace Some_Value"), "{}", c[0]);
}

/// Walking into one of the donor's trigger volumes crashes the game if the
/// volume has no node, so the mission gets one without a script.
#[test]
fn trigger_volumes_get_nodes() {
    let d = setup("triggers");
    let nodes = text::compile(
        "m_stock_NodeArray = [
            { name = box pos = (1.0, 2.0, 3.0) shared_box triggerscript = boxScript }
            { name = box2 class = levelgeometry triggerscript = box2Script }
            { name = m_one_start class = levelgeometry triggerscript = oursScript }
            { name = someone class = pedestrian triggerscript = NullScript }
            { name = wall class = levelgeometry }
        ]",
    )
    .unwrap();
    for detail in ["missionshi", "missionslo"] {
        let path = d.0.join(format!("data/{detail}/M_Stock/m_stock.pak.xbx"));
        let mut p = game::read_pak(&path).unwrap();
        p.entries.push(Entry {
            kind: qbkey(".nqb"),
            data: nodes.write(),
            ..p.entries[0].clone()
        });
        fs::write(&path, p.write().unwrap().0).unwrap();
    }
    let mods = modding::load_all(&d.mods(&["one"])).unwrap();
    modding::apply(&d.0, &mods, false).unwrap();
    let p = game::read_pak(&d.0.join("data/missionshi/m_one/m_one.pak.xbx")).unwrap();
    let i = p.find("missions\\m_one\\m_one.qb.xbx").unwrap();
    let q = QbFile::parse(&p.entries[i].data).unwrap();
    let want = text::compile(
        "n = [
            { name = m_one_start }
            { name = box pos = (1.0, 2.0, 3.0) class = levelgeometry }
            { name = box2 class = levelgeometry }
        ]",
    )
    .unwrap();
    assert_eq!(global(&q, "m_one_NodeArray"), global(&want, "n"));
    let Some(Value::Array(names)) = global(&q, "m_one_NodeArray_SortedNames") else {
        panic!()
    };
    assert_eq!(names.items.len(), 3);
}

/// A model and its textures move into a stock mission, from another or from a
/// zone. A zone's ids are for another kind of archive, so they change.
#[test]
fn assets_are_copied() {
    let d = setup("assets");
    let entry = |kind: &str, name_a, pak_b, data: &[u8]| Entry {
        kind: qbkey(kind),
        name_a,
        pak_a: qbkey("mission"),
        name_b: 0,
        pak_b,
        flags: 0,
        name: None,
        data: data.to_vec(),
    };
    let donor = Pak {
        entries: vec![
            entry(".img", 0xaa, 0, b"other"),
            entry(".img", 0xbb, 0, b"textures"),
            entry(".skin", 0xcc, 0xbb, b"a made-up model"),
        ],
        last: entry("last", 0, 0, &Pak::standard_trailer()),
        split: false,
        table_pad: Vec::new(),
    };
    for detail in ["missionshi", "missionslo"] {
        d.put(
            &format!("data/{detail}/m_donor/m_donor.pak.xbx"),
            donor.write().unwrap().0,
        );
    }
    let mut zone = donor;
    for e in &mut zone.entries {
        e.pak_a = 0;
    }
    for detail in ["ZonesHi", "ZonesLo"] {
        d.put(
            &format!("data/{detail}/shed/shed.pak.xbx"),
            zone.write().unwrap().0,
        );
    }
    for detail in ["cutscenesHi", "cutscenesLo"] {
        d.put(
            &format!("data/{detail}/M_Scene/xbx/m_scene_main/m_scene_main.pak.xbx"),
            zone.write().unwrap().0,
        );
    }
    d.put("mods/pal/scripts/game/mission.q", "pal = 1");

    for (line, want) in [
        ("m_stock m_donor", "expected `assets:"),
        ("m_stock m_donor cc", "expected `assets:"),
        ("m_stock m_donor 0xcc:head", "expected `assets:"),
        ("m_stock m_donor 0xcc+up", "expected `assets:"),
        ("m_stock m_donor 0xcc+inf", "expected `assets:"),
        // The bone is for real models only.
        ("m_stock m_donor 0xcc:96", "not a .skin file"),
        ("m_stock m_donor 0xcc+5.33", "not a .skin file"),
        ("m_stock m_donor 0xdd", "has no file 0x000000dd"),
        (
            "m_stock m_nope 0xcc",
            "no mission, zone, player outfit or cutscene m_nope",
        ),
    ] {
        d.put("mods/pal/mod.txt", format!("A pal\nassets: {line}\n"));
        let e = modding::load_all(&d.mods(&["pal"]))
            .and_then(|m| modding::apply(&d.0, &m, false).map(|_| ()))
            .unwrap_err()
            .to_string();
        assert!(e.contains(want), "{line}: {e}");
    }

    let new = |id: u32| id + qbkey("mission");
    for (from, want) in [
        (
            "m_donor",
            [
                (0xbb, 0),
                (0xcc, 0xbb),
                (0x1234, 0),
                (0x1234, 0),
                (0x1234, 0),
            ],
        ),
        (
            "shed",
            [
                (new(0xbb), 0),
                (new(0xcc), new(0xbb)),
                (0x1234, 0),
                (0x1234, 0),
                (0x1234, 0),
            ],
        ),
        (
            "m_scene",
            [
                (new(0xbb), 0),
                (new(0xcc), new(0xbb)),
                (0x1234, 0),
                (0x1234, 0),
                (0x1234, 0),
            ],
        ),
    ] {
        d.put(
            "mods/pal/mod.txt",
            format!("A pal\nassets: m_stock {from} 0xcc\n"),
        );
        let mods = modding::load_all(&d.mods(&["pal"])).unwrap();
        for _ in 0..2 {
            modding::apply(&d.0, &mods, false).unwrap();
            for detail in ["missionshi", "missionslo"] {
                let p = d.0.join(format!("data/{detail}/M_Stock/m_stock.pak.xbx"));
                let got: Vec<(u32, u32)> = game::read_pak(&p)
                    .unwrap()
                    .entries
                    .iter()
                    .map(|e| (e.name_a, e.pak_b))
                    .collect();
                assert_eq!(got, want);
            }
        }
    }
    // Into a mission whose own models are filed under another group.
    let mut other = entry(".skin", 0xee, 0, b"own model");
    other.pak_a = 0x77;
    let master = Pak {
        entries: vec![other],
        last: entry("last", 0, 0, &Pak::standard_trailer()),
        split: false,
        table_pad: Vec::new(),
    };
    for detail in ["missionshi", "missionslo"] {
        d.put(
            &format!("data/{detail}/m_master/m_master.pak.xbx"),
            master.write().unwrap().0,
        );
    }
    let before = {
        Backup::open(&d.0).unwrap().restore().unwrap();
        snapshot(&d.0.join("data"))
    };
    d.put("mods/pal/mod.txt", "A pal\nassets: m_master m_donor 0xcc\n");
    let mods = modding::load_all(&d.mods(&["pal"])).unwrap();
    modding::apply(&d.0, &mods, false).unwrap();
    let p = d.0.join("data/missionshi/m_master/m_master.pak.xbx");
    let got = game::read_pak(&p).unwrap();
    let id = |id: u32| id.wrapping_sub(qbkey("mission")).wrapping_add(0x77);
    let model = got.entries.iter().find(|e| e.name_a == id(0xcc)).unwrap();
    assert_eq!((model.pak_a, model.pak_b), (0x77, id(0xbb)));
    assert!(got.entries.iter().any(|e| e.name_a == id(0xbb)));

    // Into a custom mission of the same mod, next to those of its assets_from.
    d.put(
        "mods/one/mod.txt",
        "One\nrequires: custom-missions\nassets: m_one shed 0xcc\n",
    );
    let mods = modding::load_all(&d.mods(&["one"])).unwrap();
    modding::apply(&d.0, &mods, false).unwrap();
    let p = d.0.join("data/missionslo/m_one/m_one.pak.xbx");
    let got = game::read_pak(&p).unwrap();
    for id in [0x1234, new(0xbb), new(0xcc)] {
        assert!(got.entries.iter().any(|e| e.name_a == id), "{id:#x}");
    }
    Backup::open(&d.0).unwrap().restore().unwrap();
    assert!(before == snapshot(&d.0.join("data")));
}

/// A cutscene gets a second name. The game must find everything under it, and
/// know the size of the archives.
#[test]
fn cutscenes_are_copied() {
    let d = setup("cutscenes");
    let script = |path: &str, src: &str| {
        let q = text::compile(src).unwrap();
        Entry {
            kind: qbkey(".qb"),
            name_a: qbkey(path.strip_suffix(".xbx").unwrap()),
            pak_a: 0,
            name_b: qbkey(&format!("c:\\gun\\data\\{path}")),
            pak_b: 0,
            flags: 0x20,
            name: Some(path.to_string()),
            data: q.write(),
        }
    };
    let pak = |entries| Pak {
        entries,
        last: Entry {
            kind: last_key(),
            name_a: 0,
            pak_a: 0,
            name_b: 0,
            pak_b: 0,
            flags: 0,
            name: None,
            data: Pak::standard_trailer(),
        },
        split: false,
        table_pad: Vec::new(),
    };
    let sizes = "pak_sizes_xbx = { bt_9_main = { size=1 } }\npak_sizes_xbx_largest = 2\n";
    for (detail, scripts) in [("Hi", "pakhi"), ("Lo", "paklo")] {
        let main = pak(vec![script(
            "cutscenes\\bt_9\\bt_9_main_scripts.qb.xbx",
            "bt_9_cifstruct = { cam=\"cutscenes\\bt_9\\cam_0\" other=\"x\\cobt_9\" }\n\
             script bt_9_main_startup\n    printf \"hi\"\nendscript\n",
        )]);
        d.put(
            &format!("data/cutscenes{detail}/BT_9/xbx/bt_9_main/bt_9_main.pak.xbx"),
            main.write().unwrap().0,
        );
        d.put(
            &format!("data/{scripts}/qb.pak.xbx"),
            pak(vec![script("scripts\\pak_sizes_xbx.qb.xbx", sizes)])
                .write()
                .unwrap()
                .0,
        );
    }
    let before = snapshot(&d.0.join("data"));
    d.put("mods/pal/scripts/game/mission.q", "pal = 1");
    for (line, want) in [
        ("scene", "expected `cutscene:"),
        ("Scene bt_9", "expected `cutscene:"),
        ("scene ../bt_9", "expected `cutscene:"),
        ("scene bt_8", "no bt_8 to copy"),
    ] {
        d.put("mods/pal/mod.txt", format!("A pal\ncutscene: {line}\n"));
        let e = modding::load_all(&d.mods(&["pal"]))
            .and_then(|m| modding::apply(&d.0, &m, false).map(|_| ()))
            .unwrap_err()
            .to_string();
        assert!(e.contains(want), "{line}: {e}");
    }

    d.put("mods/pal/mod.txt", "A pal\ncutscene: scene bt_9\n");
    let mods = modding::load_all(&d.mods(&["pal"])).unwrap();
    for _ in 0..2 {
        modding::apply(&d.0, &mods, false).unwrap();
        for (detail, scripts) in [("Hi", "pakhi"), ("Lo", "paklo")] {
            let p = d.0.join(format!(
                "data/cutscenes{detail}/scene/xbx/scene_main/scene_main.pak.xbx"
            ));
            let got = game::read_pak(&p).unwrap();
            let e = &got.entries[0];
            assert_eq!(
                e.name.as_deref(),
                Some("cutscenes\\scene\\scene_main_scripts.qb.xbx")
            );
            assert_eq!(e.name_a, qbkey("cutscenes\\scene\\scene_main_scripts.qb"));
            let q = QbFile::parse(&e.data).unwrap();
            let names: Vec<u32> = q.items.iter().map(|i| i.name).collect();
            assert_eq!(names, ["scene_cifstruct", "scene_main_startup"].map(qbkey));
            let Value::Struct(cif) = &q.items[0].value else {
                panic!()
            };
            let texts: Vec<&[u8]> = cif
                .items
                .iter()
                .filter_map(|(_, v)| match v {
                    Value::String(s) => Some(&s[..]),
                    _ => None,
                })
                .collect();
            // Only whole names change.
            assert_eq!(texts, [&b"cutscenes\\scene\\cam_0"[..], b"x\\cobt_9"]);

            let table = game::read_pak(&d.0.join(format!("data/{scripts}/qb.pak.xbx"))).unwrap();
            let q = QbFile::parse(&table.entries[0].data).unwrap();
            let size = fs::metadata(&p).unwrap().len() as i32;
            let Value::Struct(t) = &q.items[0].value else {
                panic!()
            };
            assert_eq!(t.items.len(), 2);
            let (name, Value::Struct(s)) = &t.items[1] else {
                panic!()
            };
            assert_eq!(*name, qbkey("scene_main"));
            assert!(s.items == [(qbkey("size"), Value::Int(size))]);
            assert!(q.items[1].value == Value::Int(size));
        }
    }
    Backup::open(&d.0).unwrap().restore().unwrap();
    assert!(before == snapshot(&d.0.join("data")));
}

#[test]
fn sounds_are_copied() {
    let d = setup("sounds");
    let mission = d.0.join("mods/one/custom/m_one/mission.q");
    let text = fs::read_to_string(&mission).unwrap();
    fs::write(
        &mission,
        text.replace("text", "sounds_from = \"m_stock\" text"),
    )
    .unwrap();
    let apply =
        || modding::load_all(&d.mods(&["one"])).and_then(|m| modding::apply(&d.0, &m, false));
    let e = apply().err().unwrap().to_string();
    assert!(e.contains("m_stock has no sounds"), "{e}");

    let table = "m_stock_sfx_addresses_xbx = [ { offset=0 size=5 checksum=7 } ]\n\
                 m_stock_sfx_size_xbx = 5\n";
    for detail in ["hi", "lo"] {
        let p =
            d.0.join(format!("data/missions{detail}/M_Stock/m_stock.pak.xbx"));
        let mut pak = game::read_pak(&p).unwrap();
        pak.entries.push(Entry {
            kind: qbkey(".qb"),
            name_a: 0x99,
            data: text::compile(table).unwrap().write(),
            ..pak.entries[0].clone()
        });
        fs::write(&p, pak.write().unwrap().0).unwrap();
        d.put(
            &format!("data/sounds{detail}/pak/M_Stock_sfx.pak.xbx"),
            detail.repeat(9),
        );
    }
    let before = snapshot(&d.0.join("data"));
    apply().unwrap();
    for detail in ["hi", "lo"] {
        let data =
            fs::read(d.0.join(format!("data/sounds{detail}/pak/m_one_sfx.pak.xbx"))).unwrap();
        assert_eq!(data, detail.repeat(9).as_bytes());
        let p =
            d.0.join(format!("data/missions{detail}/m_one/m_one.pak.xbx"));
        let q = QbFile::parse(&game::read_pak(&p).unwrap().entries[0].data).unwrap();
        assert!(global(&q, "m_one_sfx_addresses_xbx").is_some());
        assert!(matches!(
            global(&q, "m_one_sfx_size_xbx"),
            Some(Value::Int(5))
        ));
    }
    Backup::open(&d.0).unwrap().restore().unwrap();
    assert!(before == snapshot(&d.0.join("data")));
}
