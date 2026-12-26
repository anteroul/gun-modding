//! Every character in the game: which models it is made of, and where they are.
//!
//! `scripts\appearance_ped.qb` lists characters as parts (body, hat, hair...),
//! each picking an entry from an array of the same name in `cas_ped_m.qb` and
//! friends. The entry names a mesh, e.g. `models/peds/Ped_Crude/Ped_Crude.skin`.
//! An archive stores that mesh under `qbkey(path) + pak_a`.
//!
//! Cutscenes have their own, more detailed models that no script lists, as
//! separate heads and bodies.

use std::collections::{BTreeMap, HashMap};
use std::fs::{self, File};
use std::io::{BufReader, Read, Seek, SeekFrom};
use std::path::{Path, PathBuf};

use crate::dbg::Symbols;
use crate::model::{parse_textures, Skin, Texture};
use crate::pak::{last_key, ENTRY_SIZE, FLAG_HAS_NAME, NAME_SIZE};
use crate::qb::{QbFile, Struct, Value};
use crate::{game, modding, qbkey, Error, Result};

/// Folders under `data/` with full-detail character models, best first.
const DIRS: [&str; 4] = ["playerhi", "missionshi", "ZonesHi", "cutsceneshi"];
const APPEARANCES: &str = "scripts/appearance_ped";
/// Where the lists of parts are.
const PARTS: [&str; 3] = [
    "scripts/cas_ped_m",
    "scripts/cas_ped_f",
    "scripts/game/cas_skater_m",
];
/// `name = body + head`, models under `models/cutscenes/`.
const CUTSCENE_MODELS: &str = include_str!("cutscene_models.txt");

fn io(p: &Path) -> impl Fn(std::io::Error) -> Error + '_ {
    move |e| Error::Format(format!("{}: {e}", p.display()))
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub enum Group {
    People,
    Animals,
    Cutscene,
    /// Shipped, but no character is made from it.
    Unused,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Part {
    /// Checksum of the mesh's path.
    pub mesh: u32,
    /// Checksum of the path of a dictionary that replaces its textures.
    pub textures: Option<u32>,
}

#[derive(Debug, Clone)]
pub struct Character {
    pub name: String,
    pub group: Group,
    /// Each slot shows one of its options. `None` leaves the slot empty.
    pub slots: Vec<Vec<Option<Part>>>,
    pub scale: [f32; 3],
}

impl Character {
    /// How many of the slots vary.
    pub fn choices(&self) -> usize {
        self.slots.iter().filter(|s| s.len() > 1).count()
    }

    /// The parts of one look. `pick(n)` returns a number below `n`.
    pub fn look(&self, mut pick: impl FnMut(usize) -> usize) -> Vec<&Part> {
        self.slots
            .iter()
            .filter_map(|s| s[pick(s.len())].as_ref())
            .collect()
    }
}

/// A file inside an archive.
#[derive(Debug, Clone)]
struct Place {
    /// The `.pak`, with the size of what precedes the `.pab` if there is one.
    pak: PathBuf,
    split: Option<u64>,
    offset: u64,
    size: usize,
    /// The dictionary that goes with a mesh: a key of the same archive.
    link: Option<Box<Place>>,
}

impl Place {
    fn read(&self) -> Result<Vec<u8>> {
        let (path, offset) = match self.split {
            Some(n) if self.offset >= n => (game::pab_path(&self.pak), self.offset - n),
            _ => (self.pak.clone(), self.offset),
        };
        let mut f = File::open(&path).map_err(io(&path))?;
        f.seek(SeekFrom::Start(offset)).map_err(io(&path))?;
        let mut out = vec![0; self.size];
        f.read_exact(&mut out).map_err(io(&path))?;
        Ok(out)
    }
}

pub struct Catalog {
    pub characters: Vec<Character>,
    /// Characters that scripts mention but whose models didn't ship.
    pub missing: Vec<String>,
    meshes: HashMap<u32, Place>,
    dictionaries: HashMap<u32, Place>,
}

/// One part of a character, ready to draw.
pub struct PartModel {
    pub skin: Skin,
    pub textures: Vec<Texture>,
}

/// The unmodded copy of a file, if `gun mod` has one.
fn pristine(game_dir: &Path, path: PathBuf) -> PathBuf {
    let backup = path
        .strip_prefix(game_dir.join("data"))
        .map(|rel| game_dir.join(modding::BACKUP_DIR).join("files").join(rel));
    match backup {
        Ok(b) if b.exists() => b,
        _ => path,
    }
}

/// Find the meshes and dictionaries in an archive by its table alone.
fn index_archive(path: &Path, cat: &mut Catalog) -> Result<()> {
    let size = fs::metadata(path).map_err(io(path))?.len();
    let split = game::pab_path(path).exists().then_some(size);
    let mut f = BufReader::new(File::open(path).map_err(io(path))?);
    let (skin, stex, last) = (qbkey(".skin"), qbkey(".stex"), last_key());
    let mut found = Vec::new();
    let mut at = 0u64;
    loop {
        let mut e = [0; ENTRY_SIZE];
        f.read_exact(&mut e).map_err(io(path))?;
        let w = |i: usize| u32::from_le_bytes(e[i * 4..][..4].try_into().unwrap());
        if w(0) == last {
            break;
        }
        if w(0) == skin || w(0) == stex {
            let place = Place {
                pak: path.to_path_buf(),
                split,
                offset: at + w(1) as u64,
                size: w(2) as usize,
                link: None,
            };
            found.push((w(0), w(3), w(4), w(6), place));
        }
        at += ENTRY_SIZE as u64;
        if w(7) & FLAG_HAS_NAME != 0 {
            f.seek_relative(NAME_SIZE as i64).map_err(io(path))?;
            at += NAME_SIZE as u64;
        }
    }
    for (kind, id, group, link, place) in &found {
        let path = id.wrapping_sub(*group);
        let mut place = place.clone();
        if *kind == stex {
            cat.dictionaries.entry(path).or_insert(place);
        } else {
            place.link = found
                .iter()
                .find(|f| f.0 == stex && f.1 == *link)
                .map(|f| Box::new(f.4.clone()));
            cat.meshes.entry(path).or_insert(place);
        }
    }
    Ok(())
}

fn field<'a>(s: &'a Struct, name: &str) -> Option<&'a Value> {
    let k = qbkey(name);
    s.items.iter().find(|(n, _)| *n == k).map(|(_, v)| v)
}

fn has_flag(s: &Struct, name: &str) -> bool {
    s.items.contains(&(0, Value::Checksum(qbkey(name))))
}

fn path_key(v: Option<&Value>) -> Option<u32> {
    match v {
        Some(Value::String(s) | Value::LocalString(s)) => Some(qbkey(&String::from_utf8_lossy(s))),
        _ => None,
    }
}

/// An entry in a list of parts.
struct Choice {
    id: Option<u32>,
    random: bool,
    mesh: Option<u32>,
    textures: Option<u32>,
}

type PartLists = HashMap<u32, Vec<Choice>>;

fn part_lists(files: &[QbFile]) -> PartLists {
    let mut out = PartLists::new();
    for item in files.iter().flat_map(|f| &f.items) {
        let Value::Array(a) = &item.value else {
            continue;
        };
        let list = a.items.iter().filter_map(|v| match v {
            Value::Struct(s) => Some(Choice {
                id: match field(s, "desc_id") {
                    Some(Value::Checksum(c)) => Some(*c),
                    _ => None,
                },
                random: !has_flag(s, "no_random"),
                mesh: path_key(field(s, "mesh")),
                textures: path_key(field(s, "tex")),
            }),
            _ => None,
        });
        out.entry(item.name).or_default().extend(list);
    }
    out
}

/// "Appearance_JoeKragen" -> "Joe Kragen"
fn display_name(raw: &str) -> String {
    let s = raw
        .strip_prefix("Appearance_")
        .or_else(|| raw.strip_prefix("appearance_"))
        .unwrap_or(raw);
    let mut out = String::new();
    let mut prev = ' ';
    for c in s.chars() {
        if c == '_' {
            if prev != ' ' {
                out.push(' ');
                prev = ' ';
            }
            continue;
        }
        if c.is_uppercase() && prev.is_lowercase() {
            out.push(' ');
        }
        if prev == ' ' {
            out.extend(c.to_uppercase());
        } else {
            out.push(c);
        }
        prev = c;
    }
    out
}

impl Catalog {
    /// Reads the scripts and archive tables, not the models themselves.
    pub fn load(game_dir: &Path) -> Result<Catalog> {
        let data = game_dir.join("data");
        let mut cat = Catalog {
            characters: Vec::new(),
            missing: Vec::new(),
            meshes: HashMap::new(),
            dictionaries: HashMap::new(),
        };
        for dir in DIRS {
            let dir = data.join(dir);
            for f in game::files(&dir).map_err(io(&dir))? {
                if game::is_archive(&f) {
                    index_archive(&pristine(game_dir, f), &mut cat)?;
                }
            }
        }

        let script = |name: &str| -> Result<QbFile> {
            let p = pristine(game_dir, data.join(format!("{name}.qb.xbx")));
            QbFile::parse(&fs::read(&p).map_err(io(&p))?)
        };
        let mut names = Symbols::new();
        if let Ok(b) = fs::read(data.join(format!("{APPEARANCES}.dbg"))) {
            names.add_dbg(&String::from_utf8_lossy(&b));
        }
        let lists = part_lists(&PARTS.map(script).into_iter().collect::<Result<Vec<_>>>()?);
        for item in script(APPEARANCES)?.items {
            if let Value::Struct(s) = &item.value {
                let name = names
                    .get(item.name)
                    .map_or_else(|| format!("{:08x}", item.name), display_name);
                cat.add_appearance(name, s, &lists);
            }
        }
        cat.add_cutscene_models();
        cat.merge_twins();
        cat.characters
            .sort_by_cached_key(|c| (c.group, c.name.to_lowercase()));
        cat.missing.sort_by_key(|n| n.to_lowercase());
        cat.missing.dedup();
        Ok(cat)
    }

    fn part(&self, c: &Choice) -> Option<Part> {
        let mesh = c.mesh.filter(|m| self.meshes.contains_key(m))?;
        Some(Part {
            mesh,
            textures: c.textures.filter(|t| self.dictionaries.contains_key(t)),
        })
    }

    fn add_appearance(&mut self, name: String, s: &Struct, lists: &PartLists) {
        let mut slots: Vec<Vec<Option<Part>>> = Vec::new();
        let mut complete = true;
        let mut group = Group::People;
        let animal_lists = ["ped_animal", "ped_horse_body"].map(qbkey);
        // The stump that shows once a head is shot off.
        let hidden = ["ped_ApacheHeadChunk", "ped_m_cavalry_chunk"].map(qbkey);
        // Without these a character is still whole.
        let extras = [
            "ped_m_hats",
            "ped_m_accessories",
            "OnHandPistols",
            "OffHandPistols",
        ];
        let extras = extras.map(qbkey);

        let add_random = |list: u32, slots: &mut Vec<Vec<Option<Part>>>| {
            let Some(all) = lists.get(&list) else {
                return true;
            };
            let mut options: Vec<Option<Part>> = Vec::new();
            for c in all.iter().filter(|c| c.random) {
                let part = self.part(c);
                // Skip what didn't ship, but keep "nothing" as an option.
                if (part.is_some() || c.mesh.is_none()) && !options.contains(&part) {
                    options.push(part);
                }
            }
            let any = options.iter().any(Option::is_some);
            if any {
                slots.push(options);
            }
            any || all.iter().all(|c| c.mesh.is_none())
        };

        for (key, value) in &s.items {
            if hidden.contains(key) {
                continue;
            }
            if *key == qbkey("random_parts") {
                let mut stack = vec![value];
                while let Some(v) = stack.pop() {
                    match v {
                        Value::Array(a) => stack.extend(&a.items),
                        Value::Checksum(list) => {
                            if animal_lists.contains(list) {
                                group = Group::Animals;
                            }
                            complete &= add_random(*list, &mut slots);
                        }
                        _ => {}
                    }
                }
                continue;
            }
            let (Value::Struct(choice), Some(list)) = (value, lists.get(key)) else {
                continue;
            };
            if animal_lists.contains(key) {
                group = Group::Animals;
            }
            if has_flag(choice, "randomized_desc_id") {
                complete &= add_random(*key, &mut slots) || extras.contains(key);
            } else if let Some(Value::Checksum(id)) = field(choice, "desc_id") {
                let Some(c) = list.iter().find(|c| c.id == Some(*id)) else {
                    complete &= extras.contains(key);
                    continue;
                };
                match self.part(c) {
                    Some(p) => slots.push(vec![Some(p)]),
                    None => complete &= c.mesh.is_none() || extras.contains(key),
                }
            }
        }
        if slots.is_empty() || !complete {
            self.missing.push(name);
            return;
        }
        let scale = match field(s, "scale") {
            Some(Value::Vector(x, y, z)) => [*x, *y, *z],
            _ => [1.0; 3],
        };
        self.characters.push(Character {
            name,
            group,
            slots,
            scale,
        });
    }

    /// The characters in `cutscene_models.txt`.
    fn add_cutscene_models(&mut self) {
        for line in CUTSCENE_MODELS.lines().filter(|l| !l.starts_with('#')) {
            let Some((name, models)) = line.split_once(" = ") else {
                continue;
            };
            let whole = models.strip_prefix('/');
            let meshes: Vec<u32> = match whole {
                Some(path) => vec![qbkey(path)],
                None => models
                    .split(" + ")
                    .map(|m| qbkey(&format!("models/cutscenes/{m}.skin")))
                    .collect(),
            };
            if !meshes.iter().all(|m| self.meshes.contains_key(m)) {
                self.missing.push(name.to_string());
                continue;
            }
            // Some of these heads are also listed as a character of their own.
            if meshes.len() > 1 {
                self.characters.retain(|c| match &c.slots[..] {
                    [slot] if c.group != Group::Cutscene => {
                        !matches!(&slot[..], [Some(p)] if meshes.contains(&p.mesh))
                    }
                    _ => true,
                });
            }
            let slot = |mesh| {
                vec![Some(Part {
                    mesh,
                    textures: None,
                })]
            };
            self.characters.push(Character {
                name: name.to_string(),
                group: if whole.is_some() {
                    Group::Unused
                } else {
                    Group::Cutscene
                },
                slots: meshes.into_iter().map(slot).collect(),
                scale: [1.0; 3],
            });
        }
    }

    /// Several entries can describe the same thing; keep the shortest name.
    fn merge_twins(&mut self) {
        let mut seen: BTreeMap<String, usize> = BTreeMap::new();
        let mut out: Vec<Character> = Vec::new();
        for c in self.characters.drain(..) {
            let key = format!("{:?}{:?}", c.slots, c.scale);
            match seen.get(&key) {
                Some(&i) => {
                    if c.name.len() < out[i].name.len() {
                        out[i].name = c.name;
                    }
                }
                None => {
                    seen.insert(key, out.len());
                    out.push(c);
                }
            }
        }
        self.characters = out;
    }

    pub fn load_part(&self, part: &Part) -> Result<PartModel> {
        let place = self
            .meshes
            .get(&part.mesh)
            .ok_or_else(|| Error::Format(format!("no model {:#010x}", part.mesh)))?;
        let mut textures = Vec::new();
        // The replacement comes first, so it is the one that's found.
        for d in [
            part.textures.and_then(|t| self.dictionaries.get(&t)),
            place.link.as_deref(),
        ]
        .into_iter()
        .flatten()
        {
            textures.extend(parse_textures(&d.read()?)?);
        }
        Ok(PartModel {
            skin: Skin::parse(&place.read()?)?,
            textures,
        })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn names() {
        assert_eq!(display_name("Appearance_JoeKragen"), "Joe Kragen");
        assert_eq!(display_name("Appearance_Apache_1"), "Apache 1");
        assert_eq!(display_name("Cowboy_NoGun"), "Cowboy No Gun");
    }
}
