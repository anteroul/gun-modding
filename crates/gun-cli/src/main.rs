use std::collections::HashSet;
use std::fs;
use std::path::{Path, PathBuf};

use anyhow::{bail, Context, Result};
use clap::{Parser, Subcommand};
use gunfmt::dbg::Symbols;
use gunfmt::pak::{self, manifest, Pak};
use gunfmt::qbkey;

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
    /// Build the checksum -> name table from every .dbg file in the game.
    Symbols {
        /// Output TSV file.
        #[arg(short, long, default_value = "symbols.tsv")]
        out: PathBuf,
    },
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

fn main() -> Result<()> {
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
        Cmd::Symbols { out } => {
            let dir = game_dir(cli.game_dir)?;
            let syms = build_symbols(&dir)?;
            fs::write(&out, syms.to_tsv())?;
            eprintln!("wrote {} names to {}", syms.len(), out.display());
        }
    }
    Ok(())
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

pub fn pab_path(pak: &Path) -> PathBuf {
    let name = pak.file_name().unwrap_or_default().to_string_lossy();
    pak.with_file_name(name.replace(".pak.", ".pab.").replace(".PAK.", ".PAB."))
}

fn read_pak(path: &Path) -> Result<Pak> {
    let data = fs::read(path).with_context(|| format!("reading {}", path.display()))?;
    let pab = fs::read(pab_path(path)).ok();
    Pak::parse(&data, pab.as_deref()).with_context(|| format!("parsing {}", path.display()))
}

fn pak_list(path: &Path) -> Result<()> {
    let p = read_pak(path)?;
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
    let p = read_pak(path)?;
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
        fs::write(pab_path(out), pab)?;
    }
    eprintln!("built {} ({} files)", out.display(), p.entries.len());
    Ok(())
}

fn walk(dir: &Path, out: &mut Vec<PathBuf>) -> Result<()> {
    for e in fs::read_dir(dir)? {
        let p = e?.path();
        if p.is_dir() {
            walk(&p, out)?;
        } else {
            out.push(p);
        }
    }
    Ok(())
}

pub fn is_archive(p: &Path) -> bool {
    let s = p.to_string_lossy().to_ascii_lowercase().replace('\\', "/");
    s.ends_with(".pak.xbx") && !(s.contains("/sounds") && s.contains("/pak/"))
}

fn build_symbols(dir: &Path) -> Result<Symbols> {
    let mut syms = Symbols::new();
    let mut files = Vec::new();
    walk(&dir.join("data"), &mut files)?;
    files.sort();
    for f in &files {
        let name = f.to_string_lossy().to_ascii_lowercase();
        if name.ends_with(".dbg") {
            syms.add_dbg(&String::from_utf8_lossy(&fs::read(f)?));
        } else if is_archive(f) {
            let Ok(p) = read_pak(f) else { continue };
            for e in p.entries.iter().filter(|e| e.kind == qbkey(".dbg")) {
                syms.add_dbg(&String::from_utf8_lossy(&e.data));
            }
            // Archive member paths are useful names too.
            for n in p.entries.iter().filter_map(|e| e.name.as_deref()) {
                syms.insert_name(n);
            }
        }
    }
    Ok(syms)
}
