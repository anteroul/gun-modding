//! `gun exe unpack`: let PECompact unpack Gun.exe under Wine, read the
//! image from /proc/<pid>/mem while the stub spins at the OEP, recover the
//! import names from the loaded DLLs, and rebuild a plain PE.
//!
//! We spawn Wine ourselves so the game process is our descendant, which
//! Yama's default ptrace_scope=1 requires for reading its memory.

use std::collections::HashMap;
use std::fs;
use std::io::{Read, Seek, SeekFrom};
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};
use std::time::{Duration, Instant};

use anyhow::{bail, Context, Result};
use gunfmt::pe::{self, ImportDll, ImportName, IMAGE_BASE, IMPORT_DESC_RVA, OEP_RVA};

pub struct Options {
    pub game_dir: PathBuf,
    /// Proton/Wine `files` dir or a `wine` binary.
    pub wine: Option<PathBuf>,
    /// Command to run Wine through (e.g. `steam-run` on NixOS).
    pub wrapper: Option<String>,
    pub out: PathBuf,
}

fn default_proton() -> Option<PathBuf> {
    let home = PathBuf::from(std::env::var_os("HOME")?);
    let common = home.join(".local/share/Steam/steamapps/common");
    let mut cands: Vec<PathBuf> = fs::read_dir(&common)
        .ok()?
        .flatten()
        .map(|e| e.path())
        .filter(|p| {
            p.file_name()
                .is_some_and(|n| n.to_string_lossy().starts_with("Proton"))
        })
        .map(|p| p.join("files"))
        .filter(|p| p.join("bin/wine").exists())
        .collect();
    cands.sort();
    cands.pop()
}

struct Mem {
    f: fs::File,
}

impl Mem {
    fn read(&mut self, addr: u64, n: usize) -> std::io::Result<Vec<u8>> {
        let mut b = vec![0u8; n];
        self.f.seek(SeekFrom::Start(addr))?;
        self.f.read_exact(&mut b)?;
        Ok(b)
    }
    fn u32(&mut self, a: u64) -> std::io::Result<u32> {
        Ok(u32::from_le_bytes(self.read(a, 4)?.try_into().unwrap()))
    }
    fn u16(&mut self, a: u64) -> std::io::Result<u16> {
        Ok(u16::from_le_bytes(self.read(a, 2)?.try_into().unwrap()))
    }
    fn cstr(&mut self, mut a: u64) -> std::io::Result<String> {
        let mut out = Vec::new();
        loop {
            let chunk = self.read(a, 64)?;
            if let Some(i) = chunk.iter().position(|&b| b == 0) {
                out.extend_from_slice(&chunk[..i]);
                return Ok(out.iter().map(|&b| b as char).collect());
            }
            out.extend_from_slice(&chunk);
            a += 64;
        }
    }
}

fn find_game_pid() -> Option<u32> {
    for e in fs::read_dir("/proc").ok()?.flatten() {
        let Ok(pid) = e.file_name().to_string_lossy().parse::<u32>() else {
            continue;
        };
        let comm = fs::read_to_string(format!("/proc/{pid}/comm")).unwrap_or_default();
        if comm.trim().eq_ignore_ascii_case("gun.exe") {
            let maps = fs::read_to_string(format!("/proc/{pid}/maps")).unwrap_or_default();
            if maps.lines().any(|l| l.starts_with("00400000-")) {
                return Some(pid);
            }
        }
    }
    None
}

/// Export tables of the DLLs mapped into the process.
struct Exports<'a> {
    mem: &'a mut Mem,
    bases: HashMap<String, u64>,
    cache: HashMap<String, HashMap<ImportKey, Export>>,
}

#[derive(Clone, PartialEq, Eq, Hash)]
enum ImportKey {
    Name(String),
    Ord(u16),
}

#[derive(Clone)]
enum Export {
    Addr(u64),
    Forward(String),
}

impl Exports<'_> {
    fn table(&mut self, dll: &str) -> HashMap<ImportKey, Export> {
        let mut dll = dll.to_ascii_lowercase();
        if !dll.contains('.') {
            dll.push_str(".dll");
        }
        if let Some(t) = self.cache.get(&dll) {
            return t.clone();
        }
        let t = self.read_table(&dll).unwrap_or_default();
        self.cache.insert(dll, t.clone());
        t
    }

    fn read_table(&mut self, dll: &str) -> std::io::Result<HashMap<ImportKey, Export>> {
        let mut res = HashMap::new();
        let Some(&base) = self.bases.get(dll) else {
            return Ok(res);
        };
        let m = &mut *self.mem;
        let pe = base + m.u32(base + 0x3c)? as u64;
        let (erva, esz) = (m.u32(pe + 0x78)? as u64, m.u32(pe + 0x7c)? as u64);
        if erva == 0 {
            return Ok(res);
        }
        let e = base + erva;
        let (ordbase, nfun, nnames) = (m.u32(e + 16)?, m.u32(e + 20)?, m.u32(e + 24)?);
        let (funcs, names, ords) = (
            base + m.u32(e + 28)? as u64,
            base + m.u32(e + 32)? as u64,
            base + m.u32(e + 36)? as u64,
        );
        let mut by_idx = HashMap::new();
        for i in 0..nfun as u64 {
            let r = m.u32(funcs + 4 * i)? as u64;
            if r == 0 {
                continue;
            }
            let v = if (erva..erva + esz).contains(&r) {
                Export::Forward(m.cstr(base + r)?)
            } else {
                Export::Addr(base + r)
            };
            by_idx.insert(i, v.clone());
            res.insert(ImportKey::Ord((ordbase as u64 + i) as u16), v);
        }
        for i in 0..nnames as u64 {
            let idx = m.u16(ords + 2 * i)? as u64;
            if let Some(v) = by_idx.get(&idx) {
                let name_rva = m.u32(names + 4 * i)? as u64;
                let n = m.cstr(base + name_rva)?;
                res.insert(ImportKey::Name(n), v.clone());
            }
        }
        Ok(res)
    }

    fn resolve(&mut self, v: &Export, depth: usize) -> Option<u64> {
        match v {
            Export::Addr(a) => Some(*a),
            Export::Forward(_) if depth > 6 => None,
            Export::Forward(f) => {
                let (dll, func) = f.split_once('.')?;
                let key = match func.strip_prefix('#') {
                    Some(o) => ImportKey::Ord(o.parse().ok()?),
                    None => ImportKey::Name(func.to_string()),
                };
                let next = self.table(dll).get(&key)?.clone();
                self.resolve(&next, depth + 1)
            }
        }
    }

    /// address -> import key for everything `dll` exports (names preferred).
    fn by_address(&mut self, dll: &str) -> HashMap<u64, ImportKey> {
        let mut out: HashMap<u64, ImportKey> = HashMap::new();
        for (k, v) in self.table(dll) {
            if let Some(a) = self.resolve(&v, 0) {
                let better = match (out.get(&a), &k) {
                    (None, _) => true,
                    (Some(ImportKey::Ord(_)), ImportKey::Name(_)) => true,
                    (Some(ImportKey::Name(old)), ImportKey::Name(new)) => new < old, // deterministic
                    _ => false,
                };
                if better {
                    out.insert(a, k);
                }
            }
        }
        out
    }
}

pub fn run(o: Options) -> Result<()> {
    if std::env::consts::OS != "linux" {
        bail!("`gun exe unpack` reads /proc and only works on Linux (with Wine/Proton)");
    }
    let packed = fs::read(o.game_dir.join("Gun.exe")).context("reading Gun.exe")?;
    let spinning = pe::make_spinning_copy(&packed)?;
    let size_of_image = {
        let p = pe::Pe::parse(&packed)?;
        u32::from_le_bytes(packed[p.opt_off + 56..p.opt_off + 60].try_into().unwrap())
    };

    let wine_root = o
        .wine
        .clone()
        .or_else(default_proton)
        .context("no Wine found; pass --wine <Proton files dir or wine binary>")?;
    let (wine_bin, proton_files) = if wine_root.is_dir() {
        (wine_root.join("bin/wine"), Some(wine_root.clone()))
    } else {
        (
            wine_root.clone(),
            wine_root
                .parent()
                .and_then(Path::parent)
                .map(Path::to_path_buf),
        )
    };
    let wrapper = o.wrapper.clone().or_else(|| {
        // NixOS can't run Proton's binaries directly.
        (Path::new("/etc/NIXOS").exists() && which("steam-run")).then(|| "steam-run".to_string())
    });

    // Not /tmp: steam-run's sandbox gives Wine a private /tmp.
    let cache = std::env::var_os("XDG_CACHE_HOME")
        .map(PathBuf::from)
        .or_else(|| std::env::var_os("HOME").map(|h| PathBuf::from(h).join(".cache")))
        .context("HOME not set")?
        .join("gun-modding");
    let work = cache.join(format!("unpack-{}", std::process::id()));
    let prefix = cache.join("wineprefix");
    fs::create_dir_all(&work)?;
    fs::write(work.join("Gun.exe"), &spinning)?;
    fs::copy(o.game_dir.join("binkw32.dll"), work.join("binkw32.dll"))
        .context("copying binkw32.dll")?;

    let cmd = |args: &[&str]| -> Command {
        let mut c = match &wrapper {
            Some(w) => {
                let mut c = Command::new(w);
                c.arg(&wine_bin);
                c
            }
            None => Command::new(&wine_bin),
        };
        c.args(args)
            .env("WINEPREFIX", &prefix)
            .env("WINEDEBUG", "-all")
            .env("WINEDLLOVERRIDES", "mscoree,mshtml=")
            .stdout(Stdio::null())
            .stderr(Stdio::null());
        c
    };

    if !prefix.join("system.reg").exists() {
        eprintln!(
            "creating a scratch Wine prefix in {} (first run only)...",
            prefix.display()
        );
        cmd(&["wineboot", "-i"])
            .status()
            .context("running wineboot")?;
        // Proton's builtin d3d9 needs the vkd3d DLLs it normally installs itself.
        if let Some(pf) = &proton_files {
            for (arch, dir) in [("i386-windows", "syswow64"), ("x86_64-windows", "system32")] {
                let src = pf.join("lib/vkd3d").join(arch);
                let dst = prefix.join("drive_c/windows").join(dir);
                if let (Ok(rd), true) = (fs::read_dir(&src), dst.is_dir()) {
                    for f in rd.flatten() {
                        let _ = fs::copy(f.path(), dst.join(f.file_name()));
                    }
                }
            }
        }
    }

    eprintln!("starting Gun.exe under Wine until it reaches its entry point...");
    let mut child = cmd(&["Gun.exe"])
        .current_dir(&work)
        .spawn()
        .context("starting wine")?;
    let result = (|| -> Result<(Vec<u8>, Vec<ImportDll>)> {
        let start = Instant::now();
        let pid = loop {
            if let Some(p) = find_game_pid() {
                break p;
            }
            if start.elapsed() > Duration::from_secs(90) {
                bail!("Gun.exe didn't start under Wine (try --wine/--wrapper)");
            }
            std::thread::sleep(Duration::from_millis(200));
        };
        let mut mem = Mem {
            f: fs::File::open(format!("/proc/{pid}/mem")).context("opening process memory")?,
        };
        // Wait until the code at the OEP is unpacked and imports are filled.
        let expect = [0x6a, 0x60, 0x68];
        loop {
            let oep = mem
                .read((IMAGE_BASE + OEP_RVA) as u64, 3)
                .unwrap_or_default();
            if oep == expect {
                break;
            }
            if start.elapsed() > Duration::from_secs(120) {
                bail!("the unpacker never reached the entry point");
            }
            std::thread::sleep(Duration::from_millis(100));
        }
        std::thread::sleep(Duration::from_millis(1500));

        let mut image = vec![0u8; size_of_image as usize];
        let maps = fs::read_to_string(format!("/proc/{pid}/maps"))?;
        let mut bases = HashMap::new();
        for l in maps.lines() {
            let mut cols = l.split_whitespace();
            let (range, perms) = (cols.next().unwrap_or(""), cols.next().unwrap_or(""));
            let (a, b) = range.split_once('-').unwrap_or(("0", "0"));
            let (a, b) = (u64::from_str_radix(a, 16)?, u64::from_str_radix(b, 16)?);
            let (lo, hi) = (
                a.max(IMAGE_BASE as u64),
                b.min((IMAGE_BASE + size_of_image) as u64),
            );
            if lo < hi && !perms.starts_with('-') {
                let bytes = mem.read(lo, (hi - lo) as usize)?;
                image[(lo - IMAGE_BASE as u64) as usize..(hi - IMAGE_BASE as u64) as usize]
                    .copy_from_slice(&bytes);
            }
            // The path is the rest of the line and may contain spaces.
            if let Some(slash) = l.find('/') {
                let name = l[slash..]
                    .rsplit('/')
                    .next()
                    .unwrap_or("")
                    .to_ascii_lowercase();
                let is_dll = name.ends_with(".dll") || name.ends_with(".drv");
                if is_dll
                    && !bases.contains_key(&name)
                    && mem.read(a, 2).ok().as_deref() == Some(b"MZ")
                {
                    bases.insert(name, a);
                }
            }
        }

        // Import descriptors are intact; recover each IAT slot's name.
        let mut ex = Exports {
            mem: &mut mem,
            bases,
            cache: HashMap::new(),
        };
        let mut imports = Vec::new();
        let mut k = IMPORT_DESC_RVA as usize;
        loop {
            let name_rva = u32::from_le_bytes(image[k + 12..k + 16].try_into().unwrap()) as usize;
            let first = u32::from_le_bytes(image[k + 16..k + 20].try_into().unwrap()) as usize;
            if name_rva == 0 {
                break;
            }
            let end = image[name_rva..].iter().position(|&b| b == 0).unwrap_or(0);
            let dll: String = image[name_rva..name_rva + end]
                .iter()
                .map(|&b| b as char)
                .collect();
            let by_addr = ex.by_address(&dll);
            let mut thunks = Vec::new();
            let mut t = first;
            loop {
                let addr = u32::from_le_bytes(image[t..t + 4].try_into().unwrap()) as u64;
                if addr == 0 {
                    break;
                }
                let name = match by_addr.get(&addr) {
                    Some(ImportKey::Name(n)) => ImportName::Name(n.clone()),
                    Some(ImportKey::Ord(o)) => ImportName::Ordinal(*o),
                    None => {
                        bail!("couldn't identify {dll} import at IAT {t:#x} (address {addr:#x})")
                    }
                };
                thunks.push((t as u32, name));
                t += 4;
            }
            imports.push(ImportDll { dll, thunks });
            k += 20;
        }
        Ok((image, imports))
    })();
    let _ = cmd(&["wineserver", "-k"]).status();
    let _ = child.kill();
    let _ = child.wait();
    let _ = fs::remove_dir_all(&work);
    let (image, imports) = result?;

    let exe = pe::rebuild(&packed, &image, &imports)?;
    fs::write(&o.out, &exe)?;
    let imp_path = o.out.with_extension("imports.txt");
    fs::write(&imp_path, pe::imports_to_text(&imports))?;
    let n: usize = imports.iter().map(|d| d.thunks.len()).sum();
    eprintln!(
        "wrote {} ({} bytes, entry {:#x}, {n} imports from {} DLLs; list in {})",
        o.out.display(),
        exe.len(),
        IMAGE_BASE + OEP_RVA,
        imports.len(),
        imp_path.display()
    );
    Ok(())
}

fn which(cmd: &str) -> bool {
    std::env::var_os("PATH")
        .is_some_and(|p| std::env::split_paths(&p).any(|d| d.join(cmd).is_file()))
}
