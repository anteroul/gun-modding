use std::collections::{HashMap, HashSet};
use std::fs;
use std::path::{Path, PathBuf};

use anyhow::{bail, Context, Result};
use clap::{Parser, Subcommand};
use gunfmt::dbg::Symbols;
use gunfmt::game::{self, is_archive, is_qb, read_pak};
use gunfmt::modding;
use gunfmt::pak::{self, manifest};
use gunfmt::qb::QbFile;
use gunfmt::{pe, qbkey, text};

mod unpack;

#[derive(Parser)]
#[command(name = "gun", about = "Modding tools for GUN (2005)", version)]
struct Cli {
    /// Game install directory (contains Gun.exe and data/).
    #[arg(long, global = true, env = "GUN_DIR")]
    game_dir: Option<PathBuf>,
    #[command(subcommand)]
    cmd: Cmd,
}

#[derive(Subcommand)]
enum Cmd {
    /// Print the QB key checksum of each name.
    Checksum { names: Vec<String> },
    /// PAK/PAB archives.
    #[command(subcommand)]
    Pak(PakCmd),
    /// Compiled QB script files.
    #[command(subcommand)]
    Qb(QbCmd),
    /// Decompile every script in the game into a browsable folder.
    Dump {
        #[arg(short, long)]
        out: PathBuf,
        /// Also include the low-detail copies (paklo, ZonesLo, ...).
        #[arg(long)]
        all: bool,
    },
    /// Build the checksum -> name table from every .dbg file in the game.
    Symbols {
        /// Output TSV file.
        #[arg(short, long, default_value = "symbols.tsv")]
        out: PathBuf,
    },
    /// Install and remove mods.
    #[command(subcommand)]
    Mod(ModCmd),
    /// Gun.exe: unpack, patch, install.
    #[command(subcommand)]
    Exe(ExeCmd),
}

#[derive(Subcommand)]
enum ExeCmd {
    /// Produce an unpacked, runnable Gun.exe (runs the game's unpacker under Wine; Linux).
    Unpack {
        #[arg(short, long, default_value = "Gun.unpacked.exe")]
        out: PathBuf,
        /// Proton `files` directory or a wine binary (default: newest Steam Proton).
        #[arg(long)]
        wine: Option<PathBuf>,
        /// Command to run wine through, e.g. `steam-run` (default on NixOS).
        #[arg(long)]
        wrapper: Option<String>,
    },
    /// Apply code patches to an unpacked Gun.exe.
    Patch {
        exe: PathBuf,
        #[arg(short, long)]
        out: PathBuf,
        /// Patch sets to apply (default: all). See `gun exe patches`.
        #[arg(long = "set")]
        sets: Vec<String>,
    },
    /// List the available patch sets and whether an exe has them.
    Patches { exe: Option<PathBuf> },
    /// Replace the game's Gun.exe (the original is backed up).
    Install { exe: PathBuf },
    /// Put the original Gun.exe back.
    Restore,
}

#[derive(Subcommand)]
enum PakCmd {
    /// List the files in an archive.
    List { pak: PathBuf },
    /// Extract an archive into a directory, with a pak.manifest for rebuilding.
    Extract {
        pak: PathBuf,
        #[arg(short, long)]
        out: PathBuf,
    },
    /// Rebuild an archive from an extracted directory.
    Build {
        dir: PathBuf,
        /// Output .pak.xbx path; a .pab.xbx is written next to it for split archives.
        #[arg(short, long)]
        out: PathBuf,
    },
}

#[derive(Subcommand)]
enum QbCmd {
    /// Decompile a .qb.xbx file to QScript text.
    Decompile {
        file: PathBuf,
        /// Output .q file (default: stdout).
        #[arg(short, long)]
        out: Option<PathBuf>,
    },
    /// Compile QScript text to a .qb.xbx file.
    Compile {
        file: PathBuf,
        #[arg(short, long)]
        out: PathBuf,
    },
}

#[derive(Subcommand)]
enum ModCmd {
    /// Restore pristine game files, then apply the given mods in order.
    Apply {
        /// Mod folders.
        #[arg(required = true)]
        mods: Vec<PathBuf>,
        /// Show what would change without writing anything.
        #[arg(long)]
        dry_run: bool,
    },
    /// Put every file touched by `mod apply` back to its original.
    Restore,
    /// Show which mods are applied.
    Status,
}

fn main() -> Result<()> {
    // Exit quietly when piped into `head` and the like.
    #[cfg(unix)]
    unsafe {
        libc_sigpipe_default();
    }
    let cli = Cli::parse();
    match cli.cmd {
        Cmd::Checksum { names } => {
            for n in names {
                println!("0x{:08x}  {n}", qbkey(&n));
            }
        }
        Cmd::Pak(PakCmd::List { pak }) => pak_list(&pak)?,
        Cmd::Pak(PakCmd::Extract { pak, out }) => pak_extract(&pak, &out)?,
        Cmd::Pak(PakCmd::Build { dir, out }) => pak_build(&dir, &out)?,
        Cmd::Qb(QbCmd::Decompile { file, out }) => {
            let syms = symbols(cli.game_dir)?;
            let q = QbFile::parse(
                &fs::read(&file).with_context(|| format!("reading {}", file.display()))?,
            )
            .with_context(|| format!("parsing {}", file.display()))?;
            let text = text::decompile(&q, &syms);
            match out {
                Some(o) => fs::write(o, latin1(&text))?,
                None => print!("{text}"),
            }
        }
        Cmd::Qb(QbCmd::Compile { file, out }) => {
            let src = read_text(&file)?;
            let q = text::compile(&src).with_context(|| format!("compiling {}", file.display()))?;
            fs::write(&out, q.write())?;
            eprintln!("wrote {} ({} items)", out.display(), q.items.len());
        }
        Cmd::Dump { out, all } => {
            let dir = game_dir(cli.game_dir)?;
            dump(&dir, &out, all)?;
        }
        Cmd::Symbols { out } => {
            let dir = game_dir(cli.game_dir)?;
            let syms = game::build_symbols(&dir)?;
            fs::write(&out, syms.to_tsv())?;
            eprintln!("wrote {} names to {}", syms.len(), out.display());
        }
        Cmd::Mod(ModCmd::Apply { mods, dry_run }) => {
            let dir = game_dir(cli.game_dir)?;
            let loaded = modding::load_all(&mods)?;
            for m in &loaded {
                let desc = if m.description.is_empty() {
                    String::new()
                } else {
                    format!(" - {}", m.description)
                };
                eprintln!("mod {}{desc}", m.name);
                for ms in &m.missions {
                    eprintln!("  mission {}", ms.id);
                }
            }
            for c in modding::conflicts(&loaded) {
                eprintln!("warning: {c}");
            }
            let changes = modding::apply(&dir, &loaded, dry_run)?;
            for c in &changes {
                eprintln!("  {}: {}", c.file, c.detail);
            }
            if dry_run {
                eprintln!("dry run: {} file(s) would change", changes.len());
            } else {
                eprintln!(
                    "applied; {} game file(s) changed. Undo with `gun mod restore`.",
                    changes.len()
                );
            }
        }
        Cmd::Mod(ModCmd::Restore) => {
            let dir = game_dir(cli.game_dir)?;
            let mut b = modding::Backup::open(&dir)?;
            let (restored, skipped) = b.restore()?;
            eprintln!("restored {restored} file(s)");
            if skipped > 0 {
                eprintln!("{skipped} file(s) had changed since they were modded (e.g. a Steam verify) and were left as they are");
            }
        }
        Cmd::Exe(c) => exe_cmd(cli.game_dir, c)?,
        Cmd::Mod(ModCmd::Status) => {
            let dir = game_dir(cli.game_dir)?;
            let b = modding::Backup::open(&dir)?;
            if b.mods.is_empty() {
                println!("no mods applied");
            } else {
                println!("applied: {}", b.mods.join(", "));
                for f in b.written.keys() {
                    println!("  modified {f}");
                }
                for f in b.created.keys() {
                    println!("  added {f}");
                }
            }
        }
    }
    Ok(())
}

#[cfg(unix)]
unsafe fn libc_sigpipe_default() {
    extern "C" {
        fn signal(sig: i32, handler: usize) -> usize;
    }
    const SIGPIPE: i32 = 13;
    signal(SIGPIPE, 0);
}

fn game_dir(arg: Option<PathBuf>) -> Result<PathBuf> {
    let dir = match arg {
        Some(d) => d,
        None => {
            let home = std::env::var_os("HOME").context("HOME not set")?;
            PathBuf::from(home).join(".local/share/Steam/steamapps/common/GUN")
        }
    };
    if !dir.join("data").is_dir() {
        bail!(
            "{} doesn't look like a GUN install; pass --game-dir or set GUN_DIR",
            dir.display()
        );
    }
    Ok(dir)
}

/// Names for decompiling. Without a game dir, checksums print as hex.
fn symbols(arg: Option<PathBuf>) -> Result<Symbols> {
    match game_dir(arg) {
        Ok(d) => Ok(game::build_symbols(&d)?),
        Err(e) => {
            eprintln!("warning: {e}; names will be shown as checksums");
            Ok(Symbols::new())
        }
    }
}

/// Scripts are Latin-1; write text so every byte round-trips.
fn latin1(s: &str) -> Vec<u8> {
    s.chars().map(|c| c as u32 as u8).collect()
}

/// Read a .q file: UTF-8 if valid, otherwise Latin-1.
fn read_text(p: &Path) -> Result<String> {
    let b = fs::read(p).with_context(|| format!("reading {}", p.display()))?;
    Ok(match String::from_utf8(b) {
        Ok(s) => s,
        Err(e) => e.into_bytes().iter().map(|&b| b as char).collect(),
    })
}

fn pak_list(path: &Path) -> Result<()> {
    let p = read_pak(path).with_context(|| format!("reading {}", path.display()))?;
    for (i, e) in p.entries.iter().enumerate() {
        let ext = pak::kind_ext(e.kind).map_or_else(|| format!("{:08x}", e.kind), str::to_string);
        let name = e
            .name
            .clone()
            .unwrap_or_else(|| format!("<{:08x}>", e.name_a));
        println!("{i:5} {:>9} {ext:>8}  {name}", e.data.len());
    }
    eprintln!(
        "{} files{}",
        p.entries.len(),
        if p.split { " (pak+pab)" } else { "" }
    );
    Ok(())
}

/// On-disk path for an entry, unique within the archive.
fn disk_path(i: usize, e: &pak::Entry, used: &mut HashSet<String>) -> String {
    let base = match &e.name {
        Some(n) if !n.is_empty() && !n.contains("..") => n.replace('\\', "/"),
        _ => {
            let ext =
                pak::kind_ext(e.kind).map_or_else(|| format!(".{:08x}", e.kind), str::to_string);
            format!("_unnamed/{i:04}_{:08x}{ext}", e.name_a)
        }
    };
    let mut p = base.clone();
    let mut n = 1;
    while !used.insert(p.to_ascii_lowercase()) {
        p = format!("_dup{n}/{base}");
        n += 1;
    }
    p
}

fn pak_extract(path: &Path, out: &Path) -> Result<()> {
    let p = read_pak(path).with_context(|| format!("reading {}", path.display()))?;
    let mut used = HashSet::new();
    let paths: Vec<String> = p
        .entries
        .iter()
        .enumerate()
        .map(|(i, e)| disk_path(i, e, &mut used))
        .collect();
    for (e, rel) in p.entries.iter().zip(&paths) {
        let dst = out.join(rel);
        fs::create_dir_all(dst.parent().unwrap())?;
        fs::write(&dst, &e.data)?;
    }
    let rows: Vec<_> = p
        .entries
        .iter()
        .zip(&paths)
        .map(|(entry, d)| manifest::Row {
            entry,
            disk_path: d,
        })
        .collect();
    fs::write(out.join(manifest::FILE_NAME), manifest::write(&p, &rows))?;
    eprintln!("extracted {} files to {}", p.entries.len(), out.display());
    Ok(())
}

fn pak_build(dir: &Path, out: &Path) -> Result<()> {
    let text = fs::read_to_string(dir.join(manifest::FILE_NAME))
        .with_context(|| format!("no {} in {}", manifest::FILE_NAME, dir.display()))?;
    let p = manifest::read(&text, |rel| fs::read(dir.join(rel)))?;
    let (pak_bytes, pab_bytes) = p.write()?;
    fs::write(out, pak_bytes)?;
    if let Some(pab) = pab_bytes {
        fs::write(game::pab_path(out), pab)?;
    }
    eprintln!("built {} ({} files)", out.display(), p.entries.len());
    Ok(())
}

/// Low-detail copies duplicate the high-detail ones.
fn is_lo(rel: &Path) -> bool {
    rel.components().next().is_some_and(|c| {
        let s = c.as_os_str().to_string_lossy().to_ascii_lowercase();
        s.ends_with("lo") && s != "lo"
    })
}

fn dump(game_dir: &Path, out: &Path, all: bool) -> Result<()> {
    let syms = game::build_symbols(game_dir)?;
    let data = game_dir.join("data");
    // member path -> content already written there
    let mut written: HashMap<String, Vec<u8>> = HashMap::new();
    let (mut files, mut variants) = (0, 0);
    let mut emit = |member: &str, origin: &Path, bytes: &[u8]| -> Result<()> {
        let rel = member.replace('\\', "/");
        let stem = rel
            .strip_suffix(".qb.xbx")
            .or_else(|| rel.strip_suffix(".xbx"))
            .unwrap_or(&rel);
        let key = modding::norm(member);
        let dst = match written.get(&key) {
            None => out.join(format!("{stem}.q")),
            Some(prev) if prev == bytes => return Ok(()),
            Some(_) => {
                variants += 1;
                out.join("_variants").join(origin).join(format!("{stem}.q"))
            }
        };
        written.entry(key).or_insert_with(|| bytes.to_vec());
        let q = QbFile::parse(bytes)
            .with_context(|| format!("parsing {member} from {}", origin.display()))?;
        let header = format!("// {member}\n// from data/{}\n", origin.display());
        fs::create_dir_all(dst.parent().unwrap())?;
        fs::write(&dst, latin1(&(header + &text::decompile(&q, &syms))))?;
        files += 1;
        Ok(())
    };
    // Loose files first, then archives; pakhi/qb.pak (English) before the
    // language variants because of the sort order.
    let mut archives = Vec::new();
    for f in game::files(&data)? {
        let rel = f.strip_prefix(&data).unwrap().to_path_buf();
        if !all && is_lo(&rel) {
            continue;
        }
        if is_archive(&f) {
            archives.push((f, rel));
        } else if rel.to_string_lossy().ends_with(".qb.xbx") {
            let b = fs::read(&f)?;
            if is_qb(&b) {
                emit(&rel.to_string_lossy(), &rel, &b)?;
            }
        }
    }
    for (f, rel) in archives {
        let Ok(p) = read_pak(&f) else { continue };
        for e in &p.entries {
            if let Some(n) = &e.name {
                if is_qb(&e.data) {
                    emit(n, &rel, &e.data)?;
                }
            }
        }
    }
    eprintln!(
        "decompiled {files} files into {} ({variants} variant copies under _variants/)",
        out.display()
    );
    Ok(())
}

fn exe_backup(game: &Path) -> PathBuf {
    game.join(modding::BACKUP_DIR).join("exe").join("Gun.exe")
}

fn exe_cmd(game_dir_arg: Option<PathBuf>, c: ExeCmd) -> Result<()> {
    match c {
        ExeCmd::Unpack { out, wine, wrapper } => {
            let game_dir = game_dir(game_dir_arg)?;
            unpack::run(unpack::Options {
                game_dir,
                wine,
                wrapper,
                out,
            })?;
        }
        ExeCmd::Patch { exe, out, sets } => {
            let mut data = fs::read(&exe).with_context(|| format!("reading {}", exe.display()))?;
            let chosen: Vec<&pe::PatchSet> = if sets.is_empty() {
                pe::PATCH_SETS.iter().collect()
            } else {
                sets.iter()
                    .map(|n| {
                        pe::patch_set(n).with_context(|| {
                            format!("unknown patch set {n:?}; see `gun exe patches`")
                        })
                    })
                    .collect::<Result<_>>()?
            };
            for line in pe::apply(&mut data, &chosen)? {
                eprintln!("  {line}");
            }
            fs::write(&out, data)?;
            eprintln!("wrote {}", out.display());
        }
        ExeCmd::Patches { exe } => {
            let data = exe.as_ref().map(fs::read).transpose()?;
            if let Some(d) = &data {
                if pe::Pe::parse(d)?.is_packed_original() {
                    println!("this is the original packed Gun.exe (no patches; unpack it first)");
                    return Ok(());
                }
            }
            for set in pe::PATCH_SETS {
                let state = match &data {
                    None => String::new(),
                    Some(d) => {
                        let st: Vec<_> = set
                            .patches
                            .iter()
                            .map(|p| pe::patch_state(d, p))
                            .collect::<Result<_, _>>()?;
                        if st.iter().all(|s| *s == pe::PatchState::Applied) {
                            "  [applied]".into()
                        } else if st.iter().all(|s| *s == pe::PatchState::Original) {
                            "  [not applied]".into()
                        } else {
                            "  [partial/unknown]".into()
                        }
                    }
                };
                println!("{:12} {}{state}", set.name, set.description);
            }
        }
        ExeCmd::Install { exe } => {
            let game = game_dir(game_dir_arg)?;
            let new = fs::read(&exe).with_context(|| format!("reading {}", exe.display()))?;
            if pe::Pe::parse(&new)?.is_packed_original() {
                bail!("{} is the original packed exe", exe.display());
            }
            let live = game.join("Gun.exe");
            let bak = exe_backup(&game);
            if !bak.exists() {
                let cur = fs::read(&live)?;
                if !pe::Pe::parse(&cur)?.is_packed_original() {
                    bail!("the installed Gun.exe isn't the original and there's no backup; restore it with Steam's \"Verify integrity\" first");
                }
                fs::create_dir_all(bak.parent().unwrap())?;
                fs::write(&bak, cur)?;
            }
            fs::write(&live, new)?;
            eprintln!(
                "installed {} as Gun.exe (original saved in {})",
                exe.display(),
                bak.display()
            );
        }
        ExeCmd::Restore => {
            let game = game_dir(game_dir_arg)?;
            let bak = exe_backup(&game);
            let orig = fs::read(&bak).with_context(|| format!("no backup at {}", bak.display()))?;
            fs::write(game.join("Gun.exe"), orig)?;
            fs::remove_file(&bak)?;
            let _ = fs::remove_dir(bak.parent().unwrap());
            let _ = fs::remove_dir(game.join(modding::BACKUP_DIR));
            eprintln!("restored the original Gun.exe");
        }
    }
    Ok(())
}
