//! Gun.exe: rebuilding the unpacked executable and applying code patches.
//!
//! The shipped Gun.exe is packed with PECompact 2: one `.text` section of
//! compressed data (entropy 8.0) plus a loader stub in `.rsrc`. At runtime
//! the stub decompresses `.text` in place, fills the import address table
//! and jumps to the original entry point (OEP, `0x6598f9`, MSVC's
//! `WinMainCRTStartup`). Its import descriptors survive in the unpacked
//! image, but their name thunks are overwritten with resolved addresses, so
//! the names have to be recovered from the live process
//! (`gun exe unpack` does this under Wine).
//!
//! [`rebuild`] turns a memory image captured at the OEP plus the recovered
//! imports into an ordinary, runnable PE: the same section layout, the
//! entry point set to the OEP, and a fresh import table in a new `.idata`
//! section that fills the original IAT slots, so no code moves.

use crate::{Error, Result};

pub const IMAGE_BASE: u32 = 0x0040_0000;
/// Original entry point (RVA) of the unpacked code.
pub const OEP_RVA: u32 = 0x0025_98f9;
/// RVA of the import descriptor table inside the unpacked image.
pub const IMPORT_DESC_RVA: u32 = 0x002a_a63c;
/// File offset of the packer stub's final `jmp eax` (FF E0) to the OEP.
pub const STUB_JMP_OFFSET: usize = 0x1066f5;

fn u16_at(d: &[u8], o: usize) -> u16 {
    u16::from_le_bytes([d[o], d[o + 1]])
}
fn u32_at(d: &[u8], o: usize) -> u32 {
    u32::from_le_bytes(d[o..o + 4].try_into().unwrap())
}
fn put32(d: &mut [u8], o: usize, v: u32) {
    d[o..o + 4].copy_from_slice(&v.to_le_bytes());
}
fn put16(d: &mut [u8], o: usize, v: u16) {
    d[o..o + 2].copy_from_slice(&v.to_le_bytes());
}
fn align(v: u32, a: u32) -> u32 {
    v.div_ceil(a) * a
}

#[derive(Debug, Clone)]
pub struct Section {
    pub name: String,
    pub vaddr: u32,
    pub vsize: u32,
    pub raw_off: u32,
    pub raw_size: u32,
    pub characteristics: u32,
}

/// Minimal 32-bit PE view.
pub struct Pe<'a> {
    pub data: &'a [u8],
    pub pe_off: usize,
    pub opt_off: usize,
    pub sections: Vec<Section>,
}

impl<'a> Pe<'a> {
    pub fn parse(data: &'a [u8]) -> Result<Pe<'a>> {
        let bad = |m: &str| Error::Format(format!("not a usable PE file: {m}"));
        if data.len() < 0x40 || &data[..2] != b"MZ" {
            return Err(bad("no MZ header"));
        }
        let pe_off = u32_at(data, 0x3c) as usize;
        if data.get(pe_off..pe_off + 4) != Some(b"PE\0\0") {
            return Err(bad("no PE signature"));
        }
        let nsec = u16_at(data, pe_off + 6) as usize;
        let opt_size = u16_at(data, pe_off + 20) as usize;
        let opt_off = pe_off + 24;
        if u16_at(data, opt_off) != 0x10b {
            return Err(bad("not PE32"));
        }
        let st = opt_off + opt_size;
        let sections = (0..nsec)
            .map(|i| {
                let s = st + 40 * i;
                Section {
                    name: String::from_utf8_lossy(&data[s..s + 8])
                        .trim_end_matches('\0')
                        .to_string(),
                    vsize: u32_at(data, s + 8),
                    vaddr: u32_at(data, s + 12),
                    raw_size: u32_at(data, s + 16),
                    raw_off: u32_at(data, s + 20),
                    characteristics: u32_at(data, s + 36),
                }
            })
            .collect();
        Ok(Pe {
            data,
            pe_off,
            opt_off,
            sections,
        })
    }

    pub fn entry_rva(&self) -> u32 {
        u32_at(self.data, self.opt_off + 16)
    }

    pub fn rva_to_offset(&self, rva: u32) -> Option<usize> {
        self.sections.iter().find_map(|s| {
            (rva >= s.vaddr
                && rva < s.vaddr + s.raw_size.max(s.vsize)
                && rva - s.vaddr < s.raw_size)
                .then(|| (s.raw_off + rva - s.vaddr) as usize)
        })
    }

    /// Whether this is the packed original (entry point jumps into the stub).
    pub fn is_packed_original(&self) -> bool {
        self.entry_rva() == 0x1000
            && self.data.get(STUB_JMP_OFFSET..STUB_JMP_OFFSET + 2) == Some(&[0xff, 0xe0])
    }
}

/// Make a copy of the packed exe whose stub spins (`jmp $`) instead of
/// jumping to the OEP, so the unpacked image can be read before any game
/// code has run.
pub fn make_spinning_copy(packed: &[u8]) -> Result<Vec<u8>> {
    let pe = Pe::parse(packed)?;
    if !pe.is_packed_original() {
        return Err(Error::Format(
            "this isn't the original packed Gun.exe".into(),
        ));
    }
    let mut d = packed.to_vec();
    d[STUB_JMP_OFFSET] = 0xeb;
    d[STUB_JMP_OFFSET + 1] = 0xfe;
    Ok(d)
}

#[derive(Debug, Clone, PartialEq)]
pub enum ImportName {
    Name(String),
    Ordinal(u16),
}

#[derive(Debug, Clone)]
pub struct ImportDll {
    pub dll: String,
    /// IAT slot RVA and the function it imports, in descriptor order.
    pub thunks: Vec<(u32, ImportName)>,
}

/// Text form of recovered imports: `dll<TAB>iat_rva<TAB>name|#ordinal`.
pub fn imports_to_text(imps: &[ImportDll]) -> String {
    let mut s = String::from("# Gun.exe imports recovered from the running process\n");
    for d in imps {
        for (rva, n) in &d.thunks {
            let n = match n {
                ImportName::Name(n) => n.clone(),
                ImportName::Ordinal(o) => format!("#{o}"),
            };
            s.push_str(&format!("{}\t{rva:#x}\t{n}\n", d.dll));
        }
    }
    s
}

pub fn imports_from_text(text: &str) -> Result<Vec<ImportDll>> {
    let mut out: Vec<ImportDll> = Vec::new();
    for line in text
        .lines()
        .filter(|l| !l.starts_with('#') && !l.trim().is_empty())
    {
        let c: Vec<&str> = line.split('\t').collect();
        let [dll, rva, name] = c[..] else {
            return Err(Error::Format(format!("bad import line: {line}")));
        };
        let rva = u32::from_str_radix(rva.trim_start_matches("0x"), 16)
            .map_err(|_| Error::Format(format!("bad RVA in: {line}")))?;
        let name = match name.strip_prefix('#') {
            Some(o) => ImportName::Ordinal(
                o.parse()
                    .map_err(|_| Error::Format(format!("bad ordinal: {line}")))?,
            ),
            None => ImportName::Name(name.to_string()),
        };
        match out.last_mut() {
            Some(d) if d.dll == dll => d.thunks.push((rva, name)),
            _ => out.push(ImportDll {
                dll: dll.to_string(),
                thunks: vec![(rva, name)],
            }),
        }
    }
    Ok(out)
}

/// Build a runnable unpacked exe from the packed original (for its headers),
/// a memory image of `[IMAGE_BASE, IMAGE_BASE + SizeOfImage)` captured at
/// the OEP, and the recovered imports.
pub fn rebuild(packed: &[u8], image: &[u8], imports: &[ImportDll]) -> Result<Vec<u8>> {
    let pe = Pe::parse(packed)?;
    if pe.sections.len() != 2 {
        return Err(Error::Format(
            "expected the packed exe's two sections".into(),
        ));
    }
    let opt = pe.opt_off;
    let sec_align = u32_at(packed, opt + 32);
    let file_align = u32_at(packed, opt + 36);
    let size_of_image = u32_at(packed, opt + 56);
    let headers = u32_at(packed, opt + 60) as usize;
    if image.len() < size_of_image as usize {
        return Err(Error::Format(
            "memory image is smaller than SizeOfImage".into(),
        ));
    }
    for (rva, _) in imports.iter().flat_map(|d| &d.thunks) {
        if *rva as usize + 4 > image.len() {
            return Err(Error::Format(format!(
                "IAT slot {rva:#x} outside the image"
            )));
        }
    }

    // ---- new .idata section: descriptors, lookup tables, names
    let idata_rva = align(size_of_image, sec_align);
    let mut idata = vec![0u8; (imports.len() + 1) * 20];
    let mut ilts = Vec::new(); // (descriptor index, lookup table offset in idata)
    for (i, d) in imports.iter().enumerate() {
        let off = idata.len();
        idata.resize(off + (d.thunks.len() + 1) * 4, 0);
        ilts.push((i, off));
    }
    let mut thunk_values: Vec<Vec<u32>> = Vec::new();
    for d in imports {
        let mut vals = Vec::new();
        for (_, n) in &d.thunks {
            vals.push(match n {
                ImportName::Ordinal(o) => 0x8000_0000 | *o as u32,
                ImportName::Name(n) => {
                    if !idata.len().is_multiple_of(2) {
                        idata.push(0);
                    }
                    let at = idata_rva + idata.len() as u32;
                    idata.extend_from_slice(&[0, 0]); // hint
                    idata.extend_from_slice(n.as_bytes());
                    idata.push(0);
                    at
                }
            });
        }
        thunk_values.push(vals);
    }
    let mut name_rvas = Vec::new();
    for d in imports {
        name_rvas.push(idata_rva + idata.len() as u32);
        idata.extend_from_slice(d.dll.as_bytes());
        idata.push(0);
    }
    for (i, off) in ilts {
        for (k, v) in thunk_values[i].iter().enumerate() {
            put32(&mut idata, off + 4 * k, *v);
        }
        let d = i * 20;
        put32(&mut idata, d, idata_rva + off as u32); // OriginalFirstThunk
        put32(&mut idata, d + 12, name_rvas[i]);
        put32(&mut idata, d + 16, imports[i].thunks[0].0); // FirstThunk: original IAT
    }
    let idata_len = idata.len() as u32;
    idata.resize(align(idata_len, file_align) as usize, 0);

    // ---- assemble the file
    let mut image = image[..size_of_image as usize].to_vec();
    // IAT slots start out holding the lookup values, as in any linked PE.
    for (d, vals) in imports.iter().zip(&thunk_values) {
        for ((rva, _), v) in d.thunks.iter().zip(vals) {
            put32(&mut image, *rva as usize, *v);
        }
        // terminate each IAT run
        let last = d.thunks.last().unwrap().0 as usize + 4;
        put32(&mut image, last, 0);
    }
    let mut out = packed[..headers].to_vec();
    let mut raw = headers as u32;
    let st = pe.opt_off + u16_at(packed, pe.pe_off + 20) as usize;
    let mut new_secs = Vec::new();
    for s in &pe.sections {
        let size = align(s.vsize, file_align);
        new_secs.push((
            s.name.clone(),
            s.vaddr,
            s.vsize,
            raw,
            size,
            s.characteristics & !0x0200_0000,
        ));
        out.extend_from_slice(&image[s.vaddr as usize..(s.vaddr + s.vsize) as usize]);
        out.resize((raw + size) as usize, 0);
        raw += size;
    }
    new_secs.push((
        ".idata".into(),
        idata_rva,
        idata_len,
        raw,
        idata.len() as u32,
        0xc000_0040,
    ));
    out.extend_from_slice(&idata);
    if st + 40 * new_secs.len() > headers {
        return Err(Error::Format("no room for another section header".into()));
    }
    for (i, (name, va, vs, ro, rs, ch)) in new_secs.iter().enumerate() {
        let s = st + 40 * i;
        out[s..s + 40].fill(0);
        out[s..s + name.len()].copy_from_slice(name.as_bytes());
        put32(&mut out, s + 8, *vs);
        put32(&mut out, s + 12, *va);
        put32(&mut out, s + 16, *rs);
        put32(&mut out, s + 20, *ro);
        put32(&mut out, s + 36, *ch);
    }
    put16(&mut out, pe.pe_off + 6, new_secs.len() as u16);
    put32(&mut out, opt + 16, OEP_RVA);
    put32(&mut out, opt + 56, align(idata_rva + idata_len, sec_align));
    put32(&mut out, opt + 64, 0); // checksum
    let dirs = opt + 96;
    put32(&mut out, dirs + 8, idata_rva); // import directory
    put32(&mut out, dirs + 12, ((imports.len() + 1) * 20) as u32);
    let iat_lo = imports
        .iter()
        .flat_map(|d| &d.thunks)
        .map(|t| t.0)
        .min()
        .unwrap_or(0);
    let iat_hi = imports
        .iter()
        .flat_map(|d| &d.thunks)
        .map(|t| t.0 + 8)
        .max()
        .unwrap_or(0);
    put32(&mut out, dirs + 12 * 8, iat_lo); // IAT directory
    put32(&mut out, dirs + 12 * 8 + 4, iat_hi - iat_lo);
    Ok(out)
}

// ------------------------------------------------------------------ patches

/// Unused int3 padding in .text that hosts [`WINDOW_SIZE_CAVE`].
pub const CAVE_VA: u32 = 0x0063_4100;

/// stdcall `SetWindowPos` replacement for windowed mode, assembled from
/// `patch/window_size_cave.asm`: treats cx/cy as the wanted client size,
/// grows it with `AdjustWindowRectEx` for GUN's windowed style
/// (WS_POPUP|WS_CAPTION|WS_SYSMENU) and resizes without moving.
pub const WINDOW_SIZE_CAVE: [u8; 95] = [
    0x83, 0xec, 0x10, 0xc7, 0x04, 0x24, 0x00, 0x00, 0x00, 0x00, 0xc7, 0x44, 0x24, 0x04, 0x00, 0x00,
    0x00, 0x00, 0x8b, 0x44, 0x24, 0x24, 0x89, 0x44, 0x24, 0x08, 0x8b, 0x44, 0x24, 0x28, 0x89, 0x44,
    0x24, 0x0c, 0x6a, 0x00, 0x6a, 0x00, 0x68, 0x00, 0x00, 0xc8, 0x80, 0x8d, 0x44, 0x24, 0x0c, 0x50,
    0xff, 0x15, 0x2c, 0xb2, 0x67, 0x00, 0x8b, 0x44, 0x24, 0x08, 0x2b, 0x04, 0x24, 0x8b, 0x4c, 0x24,
    0x0c, 0x2b, 0x4c, 0x24, 0x04, 0x6a, 0x16, 0x51, 0x50, 0x6a, 0x00, 0x6a, 0x00, 0x6a, 0x00, 0xff,
    0x74, 0x24, 0x2c, 0xff, 0x15, 0x5c, 0xb2, 0x67, 0x00, 0x83, 0xc4, 0x10, 0xc2, 0x1c, 0x00,
];

/// A code patch: `orig` must be at `va` before it's replaced with `new`.
pub struct Patch {
    pub va: u32,
    pub orig: &'static [u8],
    pub new: &'static [u8],
    pub what: &'static str,
}

pub struct PatchSet {
    pub name: &'static str,
    pub description: &'static str,
    pub patches: &'static [Patch],
}

/// Second cave: warp the cursor to the window's client centre, assembled from
/// `patch/cursor_center_cave.asm`.
pub const CURSOR_CAVE_VA: u32 = 0x0063_4180;
pub const CURSOR_CENTER_CAVE: [u8; 66] = [
    0x83, 0xec, 0x10, 0x54, 0xff, 0x35, 0x14, 0x8c, 0x84, 0x00, 0xff, 0x15, 0x4c, 0xb2, 0x67, 0x00,
    0x8b, 0x44, 0x24, 0x08, 0xd1, 0xf8, 0x8b, 0x4c, 0x24, 0x0c, 0xd1, 0xf9, 0x89, 0x04, 0x24, 0x89,
    0x4c, 0x24, 0x04, 0x54, 0xff, 0x35, 0x14, 0x8c, 0x84, 0x00, 0xff, 0x15, 0x20, 0xb2, 0x67, 0x00,
    0xff, 0x74, 0x24, 0x04, 0xff, 0x74, 0x24, 0x04, 0xff, 0x15, 0x54, 0xb2, 0x67, 0x00, 0x83, 0xc4,
    0x10, 0xc3,
];

/// Original gameplay warp: SetCursorPos(width / 2, height / 2) in screen coordinates.
const SCREEN_CENTER_WARP: [u8; 28] = [
    0xa1, 0xdc, 0xf9, 0x7b, 0x00, 0x99, 0x2b, 0xc2, 0xd1, 0xf8, 0x50, 0xa1, 0xd8, 0xf9, 0x7b, 0x00,
    0x99, 0x2b, 0xc2, 0xd1, 0xf8, 0x50, 0xff, 0x15, 0x54, 0xb2, 0x67, 0x00,
];
/// call CURSOR_CAVE_VA, then nops.
const CLIENT_CENTER_WARP: [u8; 28] = [
    0xe8, 0x0a, 0x35, 0x17, 0x00, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90,
    0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90,
];

/// Third cave: extra bindings for the menu action set, assembled from
/// `patch/menu_bindings_cave.asm`.
pub const MENU_BINDINGS_CAVE_VA: u32 = 0x0063_4200;
pub const MENU_BINDINGS_CAVE: [u8; 110] = [
    0x56, 0xbe, 0x3a, 0x42, 0x63, 0x00, 0x0f, 0xb6, 0x46, 0x03, 0x50, 0x0f, 0xb6, 0x46, 0x02, 0x50,
    0x0f, 0xb6, 0x46, 0x01, 0x50, 0x0f, 0xb6, 0x06, 0x50, 0x8b, 0x0d, 0x38, 0x55, 0x84, 0x00, 0x83,
    0xc1, 0x18, 0xe8, 0x49, 0xbb, 0x03, 0x00, 0x83, 0xc6, 0x04, 0x81, 0xfe, 0x6e, 0x42, 0x63, 0x00,
    0x72, 0xd4, 0x5e, 0x8b, 0x0d, 0x18, 0x5f, 0x84, 0x00, 0xc3, 0x05, 0x02, 0x01, 0x38, 0x18, 0x02,
    0x01, 0x11, 0x19, 0x02, 0x01, 0x1f, 0x1a, 0x02, 0x01, 0x1e, 0x1b, 0x02, 0x01, 0x20, 0x18, 0x03,
    0x01, 0x22, 0x19, 0x03, 0x01, 0x14, 0x1a, 0x03, 0x01, 0x10, 0x1b, 0x03, 0x01, 0x12, 0x18, 0x04,
    0x03, 0x04, 0x19, 0x04, 0x03, 0x03, 0x1a, 0x04, 0x03, 0x02, 0x1b, 0x04, 0x03, 0x01,
];

/// Fourth cave: use any gamepad when the saved one is missing, assembled from
/// `patch/pad_fallback_cave.asm`.
pub const PAD_FALLBACK_CAVE_VA: u32 = 0x0063_42a0;
pub const PAD_FALLBACK_CAVE: [u8; 34] = [
    0x56, 0x89, 0xce, 0xff, 0x74, 0x24, 0x08, 0xe8, 0x84, 0xb0, 0x03, 0x00, 0x80, 0xbe, 0xec, 0x04,
    0x00, 0x00, 0x00, 0x75, 0x09, 0x6a, 0x01, 0x89, 0xf1, 0xe8, 0x72, 0xb0, 0x03, 0x00, 0x5e, 0xc2,
    0x04, 0x00,
];

pub const PATCH_SETS: &[PatchSet] = &[
    PatchSet {
        name: "resolutions",
        description:
            "offer every display mode the adapter reports (>= 640x480) instead of six 4:3 modes",
        patches: &[Patch {
            va: 0x0066_ab50,
            // mov eax,[esp+4] / mov ecx,[ecx+57c]: start of the whitelist
            // (640x480, 800x600, 1024x768, 1280x960, 1280x1024, 1600x1200)
            orig: &[0x8b, 0x44, 0x24, 0x04, 0x8b],
            new: &[0xb0, 0x01, 0xc2, 0x04, 0x00], // mov al,1 / ret 4
            what: "resolution whitelist -> always true",
        }],
    },
    PatchSet {
        name: "windowed",
        description: "run in a window (with title bar) instead of fullscreen",
        patches: &[
            Patch {
                va: 0x004e_62d5,
                orig: &[0x89, 0x1d, 0xcc, 0xf6, 0x7b, 0x00], // mov [pp.Windowed], ebx (0)
                new: &[0x89, 0x15, 0xcc, 0xf6, 0x7b, 0x00],  // mov [pp.Windowed], edx (1)
                what: "D3DPRESENT_PARAMETERS.Windowed = TRUE",
            },
            Patch {
                va: 0x0050_5475,
                orig: &[0x6a, 0x01], // fullscreen flag for the window helper
                new: &[0x6a, 0x00],
                what: "create a captioned window sized to the resolution",
            },
            Patch {
                va: CAVE_VA,
                orig: &[0xcc; WINDOW_SIZE_CAVE.len()], // int3 padding
                new: &WINDOW_SIZE_CAVE,
                what: "add a SetWindowPos wrapper that sizes the client area (code cave)",
            },
            Patch {
                va: 0x004e_696b,
                orig: &[0xff, 0x15, 0x5c, 0xb2, 0x67, 0x00], // call [SetWindowPos] after device creation
                new: &[0xe8, 0x90, 0xd7, 0x14, 0x00, 0x90],  // call CAVE_VA
                what: "size the window to the resolution after device (re)creation",
            },
            Patch {
                va: 0x0050_54dd,
                orig: &[0xff, 0x15, 0x5c, 0xb2, 0x67, 0x00], // call [SetWindowPos] at startup
                new: &[0xe8, 0x1e, 0xec, 0x12, 0x00, 0x90],  // call CAVE_VA
                what: "size the window to the resolution at startup",
            },
            Patch {
                va: 0x004e_687d,
                orig: &[0x6a, 0x03], // ShowWindow(SW_MAXIMIZE) after device creation
                new: &[0x6a, 0x05],  // SW_SHOW
                what: "don't maximize the window after creating the device",
            },
            Patch {
                va: 0x0050_4518,
                orig: &[0x6a, 0x06], // WM_ACTIVATE(inactive): ShowWindow(SW_MINIMIZE)
                new: &[0x6a, 0x08],  // SW_SHOWNA
                what: "don't minimize when the window loses focus",
            },
            Patch {
                va: 0x0050_4544,
                orig: &[0x6a, 0x03], // WM_ACTIVATE(active): ShowWindow(SW_MAXIMIZE)
                new: &[0x6a, 0x05],  // SW_SHOW
                what: "don't maximize when the window regains focus",
            },
        ],
    },
    PatchSet {
        name: "cursor-lock",
        description: "keep the cursor locked to the centre of the game window during gameplay (fixes aim drift when windowed)",
        patches: &[
            Patch {
                va: CURSOR_CAVE_VA,
                orig: &[0xcc; CURSOR_CENTER_CAVE.len()], // int3 padding
                new: &CURSOR_CENTER_CAVE,
                what: "add a routine that warps the cursor to the client-area centre (code cave)",
            },
            Patch {
                va: 0x004c_0c71,
                orig: &SCREEN_CENTER_WARP,
                new: &CLIENT_CENTER_WARP,
                what: "re-centre the cursor on the window, not on screen (width/2, height/2), each gameplay frame",
            },
        ],
    },
    PatchSet {
        name: "menu-gamepad",
        description: "use a gamepad in menus: A selects, B goes back, stick/D-pad move (also through Steam Input keyboard layouts)",
        patches: &[
            Patch {
                va: MENU_BINDINGS_CAVE_VA,
                orig: &[0xcc; MENU_BINDINGS_CAVE.len()], // int3 padding
                new: &MENU_BINDINGS_CAVE,
                what: "add a routine that binds the pad's keys and left stick in menus (code cave)",
            },
            Patch {
                va: PAD_FALLBACK_CAVE_VA,
                orig: &[0xcc; PAD_FALLBACK_CAVE.len()], // int3 padding
                new: &PAD_FALLBACK_CAVE,
                what: "add a pad scan that falls back to any connected gamepad (code cave)",
            },
            Patch {
                va: 0x005f_939c,
                orig: &[0x6a, 0x00, 0x6a, 0x0c], // menu: bind Space to slot 0 of Start
                new: &[0x6a, 0x02, 0x6a, 0x04],  // slot 2 of A
                what: "Space (pad A in Steam Input layouts) selects in menus instead of acting as Start",
            },
            Patch {
                va: 0x005f_94d5,
                orig: &[0x8b, 0x0d, 0x18, 0x5f, 0x84, 0x00], // mov ecx,[845f18], after the menu bindings
                new: &[0xe8, 0x26, 0xad, 0x03, 0x00, 0x90], // call MENU_BINDINGS_CAVE_VA
                what: "add the extra menu bindings after the game's own",
            },
            Patch {
                va: 0x005f_929b,
                orig: &[0xe8, 0x90, 0x60, 0x07, 0x00], // call the pad scan
                new: &[0xe8, 0x00, 0xb0, 0x03, 0x00], // call PAD_FALLBACK_CAVE_VA
                what: "use any connected gamepad when the saved one is missing",
            },
        ],
    },
];

pub fn patch_set(name: &str) -> Option<&'static PatchSet> {
    PATCH_SETS.iter().find(|p| p.name == name)
}

#[derive(Debug, PartialEq)]
pub enum PatchState {
    Original,
    Applied,
    Unknown,
}

pub fn patch_state(exe: &[u8], p: &Patch) -> Result<PatchState> {
    let pe = Pe::parse(exe)?;
    let off = pe
        .rva_to_offset(p.va - IMAGE_BASE)
        .ok_or_else(|| Error::Format(format!("{:#x} isn't in the file", p.va)))?;
    let cur = exe
        .get(off..off + p.orig.len())
        .ok_or(Error::Truncated(off))?;
    Ok(if cur == p.orig {
        PatchState::Original
    } else if cur == p.new {
        PatchState::Applied
    } else {
        PatchState::Unknown
    })
}

/// Apply patch sets to an unpacked exe, verifying the original bytes.
pub fn apply(exe: &mut [u8], sets: &[&PatchSet]) -> Result<Vec<String>> {
    if Pe::parse(exe)?.is_packed_original() {
        return Err(Error::Format(
            "Gun.exe is still packed; run `gun exe unpack` first".into(),
        ));
    }
    let mut log = Vec::new();
    for set in sets {
        for p in set.patches {
            match patch_state(exe, p)? {
                PatchState::Applied => {
                    log.push(format!("{}: {} (already applied)", set.name, p.what))
                }
                PatchState::Unknown => {
                    return Err(Error::Format(format!(
                        "{}: unexpected bytes at {:#x}; is this a different Gun.exe version?",
                        set.name, p.va
                    )))
                }
                PatchState::Original => {
                    let off = Pe::parse(exe)?.rva_to_offset(p.va - IMAGE_BASE).unwrap();
                    exe[off..off + p.new.len()].copy_from_slice(p.new);
                    log.push(format!("{}: {}", set.name, p.what));
                }
            }
        }
    }
    Ok(log)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn imports_text_roundtrip() {
        let imps = vec![
            ImportDll {
                dll: "KERNEL32.dll".into(),
                thunks: vec![
                    (0x27b02c, ImportName::Name("HeapCreate".into())),
                    (0x27b030, ImportName::Ordinal(7)),
                ],
            },
            ImportDll {
                dll: "d3d9.dll".into(),
                thunks: vec![(0x27b310, ImportName::Name("Direct3DCreate9".into()))],
            },
        ];
        let back = imports_from_text(&imports_to_text(&imps)).unwrap();
        assert_eq!(back.len(), 2);
        assert_eq!(back[0].thunks, imps[0].thunks);
        assert_eq!(back[1].dll, "d3d9.dll");
    }

    #[test]
    fn patches_have_matching_lengths() {
        for set in PATCH_SETS {
            for p in set.patches {
                assert_eq!(p.orig.len(), p.new.len(), "{} at {:#x}", set.name, p.va);
            }
        }
    }

    #[test]
    fn cursor_cave_call_target() {
        let rel = i32::from_le_bytes(CLIENT_CENTER_WARP[1..5].try_into().unwrap());
        assert_eq!((0x004c_0c71i64 + 5 + rel as i64) as u32, CURSOR_CAVE_VA);
        assert!(CAVE_VA + WINDOW_SIZE_CAVE.len() as u32 <= CURSOR_CAVE_VA);
    }

    #[test]
    fn menu_gamepad_call_targets() {
        let set = patch_set("menu-gamepad").unwrap();
        for (site, cave) in [
            (0x005f_94d5u32, MENU_BINDINGS_CAVE_VA),
            (0x005f_929b, PAD_FALLBACK_CAVE_VA),
        ] {
            let p = set.patches.iter().find(|p| p.va == site).unwrap();
            let rel = i32::from_le_bytes(p.new[1..5].try_into().unwrap());
            assert_eq!((site as i64 + 5 + rel as i64) as u32, cave);
        }
    }

    #[test]
    fn caves_dont_overlap() {
        let mut caves = [
            (CAVE_VA, WINDOW_SIZE_CAVE.len()),
            (CURSOR_CAVE_VA, CURSOR_CENTER_CAVE.len()),
            (MENU_BINDINGS_CAVE_VA, MENU_BINDINGS_CAVE.len()),
            (PAD_FALLBACK_CAVE_VA, PAD_FALLBACK_CAVE.len()),
        ];
        caves.sort();
        for w in caves.windows(2) {
            assert!(w[0].0 + w[0].1 as u32 <= w[1].0);
        }
    }

    #[test]
    fn cave_call_targets() {
        // The two redirected SetWindowPos calls must land on the cave.
        for (site, bytes) in [
            (0x004e_696bu32, [0x90u8, 0xd7, 0x14, 0x00]),
            (0x0050_54dd, [0x1e, 0xec, 0x12, 0x00]),
        ] {
            let rel = i32::from_le_bytes(bytes);
            assert_eq!((site as i64 + 5 + rel as i64) as u32, CAVE_VA);
        }
    }
}
