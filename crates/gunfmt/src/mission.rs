//! Custom missions: folders of QScript compiled into new mission archives.
//!
//! ```text
//! mods/my-mod/custom/m_example/
//!   mission.q    mission = { ... }   title, zone, loadout; goes into missionlinks
//!   nodes.q      nodes = [ ... ]     who and what stands where
//!   scripts.q    m_example_checkpoints and the scripts they run
//!   text.q       texts (optional)
//!   orders.q     AI orders (optional)
//! ```
//!
//! The game derives everything from a mission's name: it loads
//! `missions/<name>/<name>.pak` and `<name>_text.pak`, reads
//! `<name>_NodeArray` and `<name>_checkpoints`, and runs `<name>_INIT` /
//! `<name>_DEINIT`. The parts of that which are always the same are generated
//! here.

use std::collections::BTreeMap;
use std::fs;
use std::path::{Path, PathBuf};

use crate::checksum::{qbkey, qbkey_append};
use crate::game::file_id_name;
use crate::geometry::{open_ends, Geometry};
use crate::pak::{Entry, Pak, FLAG_HAS_NAME};
use crate::qb::{ty, Array, Item, QbFile, Struct, Value};
use crate::{text, Error, Result};

/// The folder in a mod that holds its custom missions.
pub const DIR: &str = "custom";
/// The array of menu entries that the loader mod's menus show.
pub const REGISTRY: &str = "custom_missions_list";
/// The script file holding both `missionlinks` and the registry.
pub const LINKS_FILE: &str = "scripts\\game\\mission.qb.xbx";
/// The two detail levels every mission ships in.
pub const DETAIL_DIRS: [&str; 2] = ["missionshi", "missionslo"];

const FILES: [&str; 5] = ["mission", "nodes", "scripts", "text", "orders"];

pub struct Mission {
    pub id: String,
    pub source: PathBuf,
    /// The `missionlinks` entry.
    pub link: Struct,
    /// The entry in the loader's menus.
    menu: Struct,
    /// Stock mission whose textures and geometry are copied into the archive.
    pub donor: Option<String>,
    nodes: QbFile,
    scripts: QbFile,
    text: QbFile,
    orders: Option<QbFile>,
    /// From `geometry.obj`: takes the place of the donor's geometry.
    geometry: Option<Geometry>,
    /// The stock mission whose sounds it uses.
    pub sounds: Option<String>,
    /// Collision of train cars from the donor that loses its end walls.
    open_ends: Vec<u32>,
}

fn bad(at: &Path, m: impl std::fmt::Display) -> Error {
    Error::Format(format!("{}: {m}", at.display()))
}

fn check_id(id: &str) -> std::result::Result<(), &'static str> {
    if !id.starts_with("m_") || id.len() < 3 {
        return Err("a mission's folder name must start with m_");
    }
    if !id
        .bytes()
        .all(|b| b.is_ascii_lowercase() || b.is_ascii_digit() || b == b'_')
    {
        return Err("a mission's folder name can only use a-z, 0-9 and _");
    }
    // The engine cuts the name at "_intro" to find the folder.
    if id.contains("_intro") {
        return Err("a mission's folder name can't contain _intro");
    }
    if id.len() > 32 {
        return Err("a mission's folder name can't be longer than 32 characters");
    }
    Ok(())
}

fn field(s: &Struct, name: &str) -> Option<usize> {
    let k = qbkey(name);
    s.items.iter().position(|(key, _)| *key == k)
}

fn default(s: &mut Struct, name: &str, v: Value) {
    if field(s, name).is_none() {
        s.items.push((qbkey(name), v));
    }
}

fn global(name: &str, value: Value) -> Item {
    Item {
        name: qbkey(name),
        file_id: 0,
        value,
    }
}

/// The two lists the game uses to look nodes up by name: names ordered by
/// checksum, and the index of each in the node array.
fn sorted_nodes(array: u32, nodes: &Array) -> std::result::Result<[Item; 2], String> {
    let mut names = BTreeMap::new();
    for (i, n) in nodes.items.iter().enumerate() {
        let Value::Struct(s) = n else {
            return Err(format!("node {i} isn't a {{ struct }}"));
        };
        let Some(Value::Checksum(name)) = field(s, "name").map(|f| &s.items[f].1) else {
            return Err(format!("node {i} has no name"));
        };
        if let Some(first) = names.insert(*name, i) {
            return Err(format!("nodes {first} and {i} have the same name"));
        }
    }
    let list = |suffix, elem_type, items| Item {
        name: qbkey_append(array, suffix),
        file_id: 0,
        value: Value::Array(Array { elem_type, items }),
    };
    Ok([
        list(
            "_SortedNames",
            ty::CHECKSUM,
            names.keys().map(|&n| Value::Checksum(n)).collect(),
        ),
        list(
            "_SortedIndices",
            ty::INT,
            names.values().map(|&i| Value::Int(i as i32)).collect(),
        ),
    ])
}

/// Sort the lists that go with node array `array` again, after a patch added
/// nodes to it. Does nothing for any other array.
pub(crate) fn resort_nodes(q: &mut QbFile, array: u32) -> std::result::Result<(), String> {
    let find = |q: &QbFile, name| q.items.iter().position(|i| i.name == name);
    let Some(Value::Array(nodes)) = find(q, array).map(|i| &q.items[i].value) else {
        return Ok(());
    };
    if find(q, qbkey_append(array, "_SortedNames")).is_none() {
        return Ok(());
    }
    for list in sorted_nodes(array, nodes)? {
        if let Some(i) = find(q, list.name) {
            q.items[i].value = list.value;
        }
    }
    Ok(())
}

/// Nodes for the trigger volumes in the donor's geometry. The game looks up the
/// node of any volume the player walks into and crashes if there is none. These
/// have no `triggerscript`, so nothing happens.
fn trigger_nodes(donor: &Pak) -> Result<Vec<Struct>> {
    let mut out = Vec::new();
    for e in donor.entries.iter().filter(|e| e.kind == qbkey(".nqb")) {
        for item in QbFile::parse(&e.data)?.items {
            let Value::Array(nodes) = item.value else {
                continue;
            };
            for n in nodes.items {
                let Value::Struct(n) = n else { continue };
                let get = |k| field(&n, k).map(|i| n.items[i].clone());
                let geometry = Value::Checksum(qbkey("levelgeometry"));
                // Most have their class in a struct they share.
                let is_geometry = get("class").is_none_or(|(_, c)| c == geometry);
                if get("triggerscript").is_none() || !is_geometry {
                    continue;
                }
                let mut items: Vec<_> = ["name", "pos", "angles"]
                    .map(get)
                    .into_iter()
                    .flatten()
                    .collect();
                items.push((qbkey("class"), geometry));
                out.push(Struct { items });
            }
        }
    }
    Ok(out)
}

/// Type of the table that finds nodes by prefix. It starts with the checksum of
/// its node array's name, and the game only lets go of it together with that
/// array. The donor's would stay behind and crash the main menu.
const PREFIXES: u32 = 0xa7de_a591;

impl Mission {
    pub fn load(dir: &Path) -> Result<Mission> {
        let id = dir
            .file_name()
            .unwrap_or_default()
            .to_string_lossy()
            .to_string();
        check_id(&id).map_err(|m| bad(dir, m))?;
        for f in fs::read_dir(dir).map_err(|e| bad(dir, e))? {
            let p = f.map_err(|e| bad(dir, e))?.path();
            let stem = p.file_stem().unwrap_or_default().to_string_lossy();
            if p.extension().is_some_and(|e| e == "q") && !FILES.contains(&&*stem) {
                return Err(bad(
                    &p,
                    "unknown mission file (expected mission.q, nodes.q, scripts.q, text.q or orders.q)",
                ));
            }
        }
        let read = |stem: &str| -> Result<Option<QbFile>> {
            let p = dir.join(format!("{stem}.q"));
            if !p.is_file() {
                return Ok(None);
            }
            let src = text::read_source(&p)?;
            text::compile(&src).map(Some).map_err(|e| bad(&p, e))
        };
        let need = |stem: &str| read(stem)?.ok_or_else(|| bad(dir, format!("missing {stem}.q")));

        // missionlinks entry
        let at = dir.join("mission.q");
        let mut link = match need("mission")?.items.as_slice() {
            [Item {
                name,
                value: Value::Struct(s),
                ..
            }] if *name == qbkey("mission") => s.clone(),
            _ => return Err(bad(&at, "expected just `mission = { ... }`")),
        };
        for f in ["text", "start_zone"] {
            if field(&link, f).is_none() {
                return Err(bad(&at, format!("mission needs a {f}")));
            }
        }
        if field(&link, "name").is_some() {
            return Err(bad(&at, "remove `name`: it's always the folder name"));
        }
        let donor = match field(&link, "assets_from").map(|i| link.items.remove(i).1) {
            None => None,
            Some(Value::String(s)) => Some(String::from_utf8_lossy(&s).to_string()),
            Some(_) => return Err(bad(&at, "assets_from must be a string, e.g. \"m_test\"")),
        };
        let sounds = match field(&link, "sounds_from").map(|i| link.items.remove(i).1) {
            None => None,
            Some(Value::String(s)) => Some(String::from_utf8_lossy(&s).to_string()),
            Some(_) => return Err(bad(&at, "sounds_from must be a string, e.g. \"m_st\"")),
        };
        let open_ends = match field(&link, "open_ends").map(|i| link.items.remove(i).1) {
            None => Vec::new(),
            Some(Value::Array(a)) => a
                .items
                .iter()
                .map(|v| match v {
                    Value::Checksum(id) => Ok(*id),
                    _ => Err(bad(&at, "open_ends must list ids, e.g. #0xff3f7bbe")),
                })
                .collect::<Result<_>>()?,
            Some(_) => return Err(bad(&at, "open_ends must be a list")),
        };
        let mut take = |f: &str| field(&link, f).map(|i| link.items.remove(i).1);
        let (menu_text, menu_hilite) = (take("menu_text"), take("menu_hilite"));
        let title = link.items[field(&link, "text").unwrap()].1.clone();
        let name = |s: &str| Value::Checksum(qbkey(s));
        // An entry as the game's make_left_menu and make_right_menu want it.
        let params = Struct {
            items: vec![(qbkey("mission_pak"), name(&id))],
        };
        let menu = Struct {
            items: [
                ("id", name(&format!("custom_mission_{id}"))),
                ("text", menu_text.unwrap_or(title)),
                ("pad_choose_script", name("custom_mission_choose")),
                ("pad_choose_params", Value::Struct(params)),
                ("hilite_scale", menu_hilite.unwrap_or(Value::Float(1.7))),
            ]
            .map(|(k, v)| (qbkey(k), v))
            .to_vec(),
        };
        default(&mut link, "name", Value::String(id.clone().into_bytes()));
        default(&mut link, "level", name("Level_WWW"));
        default(&mut link, "ped", Value::Int(20));
        default(&mut link, "next", name("m_mainmenu"));
        default(&mut link, "type", name("dev"));
        // Bare flag: how scripts tell custom missions from the game's own.
        link.items.push((0, name("custom_mission")));

        // Nodes
        let at = dir.join("nodes.q");
        let mut nodes = need("nodes")?;
        let i = nodes
            .items
            .iter()
            .position(|i| i.name == qbkey("nodes"))
            .ok_or_else(|| bad(&at, "expected `nodes = [ ... ]`"))?;
        let Value::Array(list) = &nodes.items[i].value else {
            return Err(bad(&at, "nodes must be an [ array ]"));
        };
        let array = qbkey(&format!("{id}_NodeArray"));
        let lists = sorted_nodes(array, list).map_err(|m| bad(&at, m))?;
        nodes.items[i].name = array;
        nodes.items.extend(lists);

        // Scripts, plus the entry points the engine calls by name
        let at = dir.join("scripts.q");
        let mut scripts = need("scripts")?;
        let find = |q: &QbFile, n: &str| q.items.iter().position(|i| i.name == qbkey(n));
        if find(&scripts, &format!("{id}_INIT")).is_none() {
            let stages = format!("{id}_checkpoints");
            let first = match find(&scripts, &stages).map(|i| &scripts.items[i].value) {
                Some(Value::Struct(s)) => s.items.first().map(|(k, _)| *k).filter(|k| *k != 0),
                _ => None,
            }
            .ok_or_else(|| {
                bad(
                    &at,
                    format!("expected `{stages} = {{ name = {{ ... }} }}` (or your own {id}_INIT)"),
                )
            })?;
            let glue = format!(
                "script {id}_INIT #{{ stage=#{first:#010x} restart_stage=#{first:#010x} }}\n\
                 custom_mission_init stages={stages} stage=<stage> restart_stage=<restart_stage>\n\
                 endscript\n"
            );
            scripts.items.extend(text::compile(&glue)?.items);
        }
        for (suffix, body) in [("DEINIT", "custom_mission_deinit\n"), ("startup", "")] {
            let n = format!("{id}_{suffix}");
            if find(&scripts, &n).is_none() {
                let glue = format!("script {n}\n{body}endscript\n");
                scripts.items.extend(text::compile(&glue)?.items);
            }
        }

        let at = dir.join("geometry.obj");
        let geometry = if at.is_file() {
            if donor.is_none() {
                return Err(bad(&at, "geometry needs an assets_from, for its textures"));
            }
            let src = text::read_source(&at)?;
            Some(Geometry::parse(&src).map_err(|e| bad(dir, e))?)
        } else {
            None
        };

        Ok(Mission {
            source: dir.to_path_buf(),
            link,
            menu,
            donor,
            nodes,
            scripts,
            text: read("text")?.unwrap_or_default(),
            orders: read("orders")?,
            geometry,
            sounds,
            open_ends,
            id,
        })
    }

    /// Changes to the game's mission list: the `missionlinks` entry and, unless
    /// the mission is `unlisted`, the entry in the loader's menus.
    pub fn registration(&self) -> (QbFile, Vec<u32>) {
        let id = qbkey(&self.id);
        let links = Struct {
            items: vec![(id, Value::Struct(self.link.clone()))],
        };
        let mut items = vec![global("missionlinks", Value::Struct(links))];
        // Bare flag: something else in the mod starts this one.
        let unlisted = (0, Value::Checksum(qbkey("unlisted")));
        if !self.link.items.contains(&unlisted) {
            let list = Array {
                elem_type: ty::STRUCT,
                items: vec![Value::Struct(self.menu.clone())],
            };
            items.push(global(REGISTRY, Value::Array(list)));
        }
        let q = QbFile { items };
        let merges = q.items.iter().map(|i| i.name).collect();
        (q, merges)
    }

    /// Path of the main archive, relative to `data/`.
    pub fn pak_path(&self, detail: &str) -> PathBuf {
        Path::new(detail)
            .join(&self.id)
            .join(format!("{}.pak.xbx", self.id))
    }

    pub fn text_pak_path(&self, detail: &str) -> PathBuf {
        self.pak_path(detail)
            .with_file_name(format!("{}_text.pak.xbx", self.id))
    }

    /// Path of the archive with the mission's own sounds, relative to `data/`.
    pub fn sounds_path(detail: &str, id: &str) -> PathBuf {
        Path::new(&detail.replace("missions", "sounds"))
            .join("pak")
            .join(format!("{id}_sfx.pak.xbx"))
    }

    /// The table that says what is where in the sounds of `donor`, under this
    /// mission's name. `from` is an archive of the donor, which may have it.
    pub fn sounds_table(&self, donor: &str, from: &Pak) -> Option<Entry> {
        let globals = ["addresses", "size"].map(|n| format!("_sfx_{n}_xbx"));
        for e in from.entries.iter().filter(|e| e.kind == qbkey(".qb")) {
            let Ok(mut q) = QbFile::parse(&e.data) else {
                continue;
            };
            q.items.retain_mut(|i| {
                let Some(n) = globals
                    .iter()
                    .find(|n| i.name == qbkey(&format!("{donor}{n}")))
                else {
                    return false;
                };
                i.name = qbkey(&format!("{}{n}", self.id));
                i.file_id = 0;
                true
            });
            if q.items.len() == globals.len() {
                return Some(self.entry(".qb", "_sfx_dat_xbx", qbkey("mission"), &q));
            }
        }
        None
    }

    fn entry(&self, ext: &str, suffix: &str, group: u32, q: &QbFile) -> Entry {
        let path = format!("missions\\{0}\\{0}{suffix}.qb.xbx", self.id);
        let id_name = file_id_name(&path);
        let mut q = q.clone();
        for i in q.items.iter_mut().filter(|i| i.file_id == 0) {
            i.file_id = qbkey(&id_name);
        }
        Entry {
            kind: qbkey(ext),
            name_a: qbkey(path.strip_suffix(".xbx").unwrap()),
            pak_a: group,
            name_b: qbkey(&format!("{id_name}.xbx")),
            pak_b: 0,
            flags: FLAG_HAS_NAME,
            data: q.write(),
            name: Some(path),
        }
    }

    fn pak(entries: Vec<Entry>, group: u32) -> Result<Vec<u8>> {
        let last = Entry {
            kind: crate::pak::last_key(),
            name_a: group,
            pak_a: group,
            name_b: 0,
            pak_b: 0,
            flags: 0,
            name: None,
            data: Pak::standard_trailer(),
        };
        let p = Pak {
            entries,
            last,
            split: false,
            table_pad: Vec::new(),
        };
        Ok(p.write()?.0)
    }

    /// The node file with `extra` nodes, except those it already has.
    fn nodes_with(&self, extra: Vec<Struct>) -> Result<QbFile> {
        let mut q = self.nodes.clone();
        let array = qbkey(&format!("{}_NodeArray", self.id));
        let name = |s: &Struct| field(s, "name").map(|i| s.items[i].1.clone());
        for item in q.items.iter_mut().filter(|i| i.name == array) {
            let Value::Array(list) = &mut item.value else {
                continue;
            };
            for n in extra.iter().filter(|n| name(n).is_some()) {
                let taken = |v: &Value| matches!(v, Value::Struct(s) if name(s) == name(n));
                if !list.items.iter().any(taken) {
                    list.items.push(Value::Struct(n.clone()));
                }
            }
            let lists = sorted_nodes(array, list).map_err(|m| bad(&self.source, m))?;
            q.items.retain(|i| lists.iter().all(|l| l.name != i.name));
            q.items.extend(lists);
            break;
        }
        Ok(q)
    }

    /// The main archive. `donor` supplies the textures and geometry, `sounds` is
    /// the [`Mission::sounds_table`].
    pub fn build_pak(&self, donor: Option<&Pak>, sounds: Option<Entry>) -> Result<Vec<u8>> {
        // Every mission archive belongs to the same group.
        let group = qbkey("mission");
        let mut entries: Vec<Entry> = donor
            .iter()
            .flat_map(|p| &p.entries)
            // Of the files with names, only the ones that belong to a model: a
            // train car without its .mqb has no skeleton, and crashes the game.
            .filter(|e| e.name.is_none() || e.kind == qbkey(".mqb"))
            .filter(|e| e.kind != PREFIXES)
            .cloned()
            .collect();
        for id in &self.open_ends {
            let opened = match entries.iter_mut().find(|e| e.name_a == *id) {
                Some(e) => open_ends(&mut e.data).map_err(|e| bad(&self.source, e))?,
                None => 0,
            };
            if opened == 0 {
                return Err(bad(
                    &self.source,
                    format!("open_ends: the assets_from has no car 0x{id:08x} with walls across its ends"),
                ));
            }
        }
        entries.splice(0..0, sounds);
        if let Some(g) = &self.geometry {
            for (ext, data) in [(".geom", g.build_geom()), (".col", g.build_col())] {
                // The last is the mission's own; some have a second one.
                entries
                    .iter_mut()
                    .rev()
                    .find(|e| e.kind == qbkey(ext))
                    .ok_or_else(|| bad(&self.source, format!("the assets_from has no {ext}")))?
                    .data = data;
            }
        }
        let nodes = match (donor, &self.geometry) {
            (Some(d), None) => self.nodes_with(trigger_nodes(d)?)?,
            _ => self.nodes.clone(),
        };
        let mut nodes = self.entry(".nqb", "", group, &nodes);
        // The node array refers to the geometry it belongs to.
        nodes.pak_b = entries
            .iter()
            .rev()
            .find(|e| e.kind == qbkey(".geom"))
            .map_or(0, |e| e.name_a);
        entries.push(nodes);
        entries.push(self.entry(".sqb", "_scripts", group, &self.scripts));
        if let Some(o) = &self.orders {
            entries.push(self.entry(".qb", "_orders", group, o));
        }
        Self::pak(entries, group)
    }

    pub fn build_text_pak(&self) -> Result<Vec<u8>> {
        Self::pak(vec![self.entry(".qb", "_text", 0, &self.text)], 0)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn ids() {
        assert!(check_id("m_showdown").is_ok());
        for id in ["showdown", "m_", "m_Show", "m_a b", "m_x_intro"] {
            assert!(check_id(id).is_err(), "{id}");
        }
    }

    #[test]
    fn added_nodes_are_sorted_in() {
        let src = |nodes: &str, names: &str, idx: &str| {
            text::compile(&format!(
                "m_x_NodeArray = [ {nodes} ]\n\
                 m_x_NodeArray_SortedNames = [ {names} ]\n\
                 m_x_NodeArray_SortedIndices = [ {idx} ]"
            ))
            .unwrap()
        };
        let mut q = src("{ name = a } { name = b } { name = c }", "a", "0");
        resort_nodes(&mut q, qbkey("m_x_NodeArray")).unwrap();
        let mut names = [("a", 0), ("b", 1), ("c", 2)];
        names.sort_by_key(|(n, _)| qbkey(n));
        let list =
            |f: &dyn Fn(&(&str, i32)) -> String| names.iter().map(f).collect::<Vec<_>>().join(" ");
        let want = src(
            "{ name = a } { name = b } { name = c }",
            &list(&|n| n.0.to_string()),
            &list(&|n| n.1.to_string()),
        );
        assert_eq!(q.write(), want.write());

        // Not a node array: left alone.
        let before = q.write();
        resort_nodes(&mut q, qbkey("m_x_NodeArray_SortedNames")).unwrap();
        assert_eq!(q.write(), before);
    }

    #[test]
    fn nodes_are_sorted_by_checksum() {
        let q = text::compile("n = [ { name = a } { name = b } { name = c } ]").unwrap();
        let Value::Array(a) = &q.items[0].value else {
            panic!()
        };
        let [names, idx] =
            sorted_nodes(qbkey("m_x_NodeArray"), a)
                .unwrap()
                .map(|i| match i.value {
                    Value::Array(a) => a,
                    _ => panic!(),
                });
        let mut want: Vec<(u32, i32)> = ["a", "b", "c"]
            .iter()
            .enumerate()
            .map(|(i, n)| (qbkey(n), i as i32))
            .collect();
        want.sort();
        let got: Vec<(u32, i32)> = names
            .items
            .iter()
            .zip(&idx.items)
            .map(|p| match p {
                (Value::Checksum(n), Value::Int(i)) => (*n, *i),
                _ => panic!(),
            })
            .collect();
        assert_eq!(got, want);

        let q = text::compile("n = [ { name = a } { name = A } ]").unwrap();
        let Value::Array(a) = &q.items[0].value else {
            panic!()
        };
        assert!(sorted_nodes(qbkey("m_x_NodeArray"), a).is_err());
    }
}
