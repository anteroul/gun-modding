//! PAK/PAB archives (`*.pak.xbx`, optionally paired with `*.pab.xbx`).
//!
//! Layout (all little-endian):
//!
//! ```text
//! entry table, one entry per file, terminated by an entry whose type is qbkey("last"):
//!   u32 type      checksum of the extension, e.g. qbkey(".qb")
//!   u32 offset    data offset, relative to the start of *this entry*
//!   u32 size      data size in bytes
//!   u32 name_a    usually qbkey(relative path)
//!   u32 pak_a     often qbkey(pak base name), else 0
//!   u32 name_b    usually qbkey("c:\gun\data\" + relative path), may be 0
//!   u32 pak_b
//!   u32 flags     0x20: a 160-byte NUL-padded path follows the entry
//! data: starts at align_up(table_end + 1, 0x80), files packed back to back,
//!       each aligned to 0x80 and zero padded. The "last" entry points at a
//!       128-byte trailer (0xABABABAB ...).
//! ```
//!
//! When a `.pab` exists, the `.pak` holds everything before the first file's
//! data and the `.pab` holds the rest; offsets are relative to the
//! concatenation of the two.
//!
//! Unknown fields are kept verbatim so an unmodified archive rebuilds
//! byte-for-byte.

use crate::checksum::qbkey;
use crate::{Error, Result};

pub const ENTRY_SIZE: usize = 32;
pub const NAME_SIZE: usize = 160;
pub const FLAG_HAS_NAME: u32 = 0x20;
pub const ALIGN: usize = 0x80;

pub fn last_key() -> u32 {
    qbkey("last")
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Entry {
    pub kind: u32,
    pub name_a: u32,
    pub pak_a: u32,
    pub name_b: u32,
    pub pak_b: u32,
    pub flags: u32,
    /// Path stored in the header (only when `flags & FLAG_HAS_NAME`).
    pub name: Option<String>,
    pub data: Vec<u8>,
}

impl Entry {
    fn header_len(&self) -> usize {
        if self.flags & FLAG_HAS_NAME != 0 {
            ENTRY_SIZE + NAME_SIZE
        } else {
            ENTRY_SIZE
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Pak {
    pub entries: Vec<Entry>,
    /// The terminating "last" entry; its `data` is everything from its data
    /// offset to the end of the archive.
    pub last: Entry,
    /// Whether this archive is stored as a `.pak` + `.pab` pair.
    pub split: bool,
    /// Bytes between the end of the entry table and the first file. Usually
    /// zero, but a few shipped archives contain leftover garbage here.
    pub table_pad: Vec<u8>,
}

fn u32_at(buf: &[u8], pos: usize) -> Result<u32> {
    buf.get(pos..pos + 4)
        .map(|b| u32::from_le_bytes(b.try_into().unwrap()))
        .ok_or(Error::Truncated(pos))
}

pub fn align_up(v: usize, a: usize) -> usize {
    (v + a - 1) & !(a - 1)
}

impl Pak {
    /// Parse a `.pak` and, if the archive is split, its `.pab`.
    pub fn parse(pak: &[u8], pab: Option<&[u8]>) -> Result<Pak> {
        let joined;
        let buf: &[u8] = match pab {
            Some(pab) => {
                joined = [pak, pab].concat();
                &joined
            }
            None => pak,
        };
        let last = last_key();
        let mut pos = 0;
        let mut entries = Vec::new();
        let mut data_start = 0;
        loop {
            let f = |i: usize| u32_at(buf, pos + i * 4);
            let (kind, off, size) = (f(0)?, f(1)? as usize, f(2)? as usize);
            let mut e = Entry {
                kind,
                name_a: f(3)?,
                pak_a: f(4)?,
                name_b: f(5)?,
                pak_b: f(6)?,
                flags: f(7)?,
                name: None,
                data: Vec::new(),
            };
            if e.flags & !0xFF != 0 {
                return Err(Error::Format(format!(
                    "bad entry flags {:#x} at {pos:#x}",
                    e.flags
                )));
            }
            if e.flags & FLAG_HAS_NAME != 0 {
                let slot = buf
                    .get(pos + ENTRY_SIZE..pos + ENTRY_SIZE + NAME_SIZE)
                    .ok_or(Error::Truncated(pos))?;
                let end = slot.iter().position(|&b| b == 0).unwrap_or(NAME_SIZE);
                e.name = Some(slot[..end].iter().map(|&b| b as char).collect());
            }
            let start = pos + off;
            let end = if kind == last {
                buf.len()
            } else {
                start + size
            };
            e.data = buf.get(start..end).ok_or(Error::Truncated(start))?.to_vec();
            pos += e.header_len();
            if kind == last {
                let first = entries.first().map_or(start, |_| data_start);
                let table_pad = buf.get(pos..first).unwrap_or_default().to_vec();
                return Ok(Pak {
                    entries,
                    last: e,
                    split: pab.is_some(),
                    table_pad,
                });
            }
            if entries.is_empty() {
                data_start = start;
            }
            entries.push(e);
        }
    }

    /// Serialise. Returns the `.pak` bytes and, for split archives, the `.pab` bytes.
    pub fn write(&self) -> Result<(Vec<u8>, Option<Vec<u8>>)> {
        let all = || self.entries.iter().chain(std::iter::once(&self.last));
        let table_len: usize = all().map(Entry::header_len).sum();
        let data_start = align_up(table_len + 1, ALIGN);

        // Assign data offsets.
        let mut offsets = Vec::with_capacity(self.entries.len() + 1);
        let mut cur = data_start;
        for e in all() {
            offsets.push(cur);
            cur = align_up(cur + e.data.len(), ALIGN);
        }
        let total = offsets.last().unwrap() + self.last.data.len();
        let mut out = vec![0u8; total];
        let pad_len = self.table_pad.len().min(data_start - table_len);
        out[table_len..table_len + pad_len].copy_from_slice(&self.table_pad[..pad_len]);

        let mut pos = 0;
        for (i, (e, &data_off)) in all().zip(&offsets).enumerate() {
            // The trailer's declared size is always 4 (one 0xABABABAB word).
            let size = if i == self.entries.len() {
                4
            } else {
                e.data.len()
            };
            let fields = [
                e.kind,
                (data_off - pos) as u32,
                size as u32,
                e.name_a,
                e.pak_a,
                e.name_b,
                e.pak_b,
                e.flags,
            ];
            for (i, v) in fields.iter().enumerate() {
                out[pos + i * 4..pos + i * 4 + 4].copy_from_slice(&v.to_le_bytes());
            }
            if e.flags & FLAG_HAS_NAME != 0 {
                let name = e.name.as_deref().unwrap_or("").as_bytes();
                if name.len() >= NAME_SIZE {
                    return Err(Error::Format(format!(
                        "path too long: {}",
                        e.name.as_deref().unwrap()
                    )));
                }
                out[pos + ENTRY_SIZE..pos + ENTRY_SIZE + name.len()].copy_from_slice(name);
            }
            out[data_off..data_off + e.data.len()].copy_from_slice(&e.data);
            pos += e.header_len();
        }

        if self.split {
            let pab = out.split_off(data_start);
            Ok((out, Some(pab)))
        } else {
            Ok((out, None))
        }
    }

    /// Build the standard 128-byte trailer used by every shipped archive.
    pub fn standard_trailer() -> Vec<u8> {
        let mut t = vec![0xABu8; ALIGN];
        t[4..16].fill(0);
        t
    }

    pub fn find(&self, name: &str) -> Option<usize> {
        let key = qbkey(name);
        self.entries.iter().position(|e| {
            e.name
                .as_deref()
                .is_some_and(|n| n.eq_ignore_ascii_case(name))
                || e.name_a == key
        })
    }
}
