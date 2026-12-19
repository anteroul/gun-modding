//! Compiled QB script files (`*.qb.xbx`).
//!
//! ```text
//! header: u32 0, u32 file size, 20 magic bytes (MAGIC)
//! root items until EOF, 20 bytes each, data immediately after:
//!   u32 type      (t << 16) | 0x0400
//!   u32 name      qbkey of the global's name
//!   u32 file id   qbkey of the source file
//!   u32 value     inline value, or absolute offset of the data
//!   u32 next      always 0
//! ```
//!
//! Struct: `u32 0x00010000, u32 first-item offset (0 = empty)`, then items of
//! `u32 type ((t << 9) | 0x100), u32 key (0 = unnamed), u32 value/offset, u32 next`.
//! Array: `u32 (t << 16) | 0x100, u32 count, u32 offset` -> for count > 1 an
//! offset list (or the raw values for int/float/checksum); for count == 1 the
//! slot points straight at the element (or holds the value inline).
//! Pair/vector: `u32 0x100` + 2/3 floats. Strings are NUL-terminated and padded
//! to 4, except inside string arrays, where they're packed and only the last
//! one is padded.
//! Script: `u32 crc, u32 size, u32 compressed size`, then the LZSS body
//! (stored raw when compressed size == size), padded to 4.
//!
//! Offsets are relative to the start of the buffer being parsed, so the same
//! code reads whole files and structs embedded in script bytecode.

use crate::{lzss, Error, Result};

pub const MAGIC: [u8; 20] = [
    0x1c, 0x08, 0x02, 0x04, 0x10, 0x04, 0x08, 0x0c, 0x0c, 0x08, 0x02, 0x04, 0x14, 0x02, 0x04, 0x0c,
    0x10, 0x10, 0x0c, 0x00,
];

pub mod ty {
    pub const NONE: u8 = 0x00;
    pub const INT: u8 = 0x01;
    pub const FLOAT: u8 = 0x02;
    pub const STRING: u8 = 0x03;
    pub const LOCAL_STRING: u8 = 0x04;
    pub const PAIR: u8 = 0x05;
    pub const VECTOR: u8 = 0x06;
    pub const SCRIPT: u8 = 0x07;
    pub const STRUCT: u8 = 0x0a;
    pub const ARRAY: u8 = 0x0c;
    pub const CHECKSUM: u8 = 0x0d;
}

#[derive(Debug, Clone, PartialEq)]
pub enum Value {
    Int(i32),
    Float(f32),
    String(Vec<u8>),
    LocalString(Vec<u8>),
    Pair(f32, f32),
    Vector(f32, f32, f32),
    Checksum(u32),
    Struct(Struct),
    Array(Array),
    Script(Script),
    /// An uncompressed, line-numbered script stored directly in a struct
    /// item (seen once, in cas_skater_m). Kept as raw bytes.
    RawScript(Vec<u8>),
}

impl Value {
    pub fn type_id(&self) -> u8 {
        match self {
            Value::Int(_) => ty::INT,
            Value::Float(_) => ty::FLOAT,
            Value::String(_) => ty::STRING,
            Value::LocalString(_) => ty::LOCAL_STRING,
            Value::Pair(..) => ty::PAIR,
            Value::Vector(..) => ty::VECTOR,
            Value::Checksum(_) => ty::CHECKSUM,
            Value::Struct(_) => ty::STRUCT,
            Value::Array(_) => ty::ARRAY,
            Value::Script(_) | Value::RawScript(_) => ty::SCRIPT,
        }
    }
}

#[derive(Debug, Clone, PartialEq, Default)]
pub struct Struct {
    /// (key, value); key 0 means an unnamed value such as a bare flag.
    pub items: Vec<(u32, Value)>,
}

#[derive(Debug, Clone, PartialEq)]
pub struct Array {
    pub elem_type: u8,
    pub items: Vec<Value>,
}

#[derive(Debug, Clone, PartialEq)]
pub struct Script {
    pub crc: u32,
    /// Decompressed bytecode.
    pub body: Vec<u8>,
    /// The bytes as stored in the file (compressed or raw). Reused on write
    /// when `body` is unchanged, so files rebuild identically even if our
    /// compressor ever differs from the original.
    pub stored: Option<Vec<u8>>,
}

impl Script {
    pub fn new(crc: u32, body: Vec<u8>) -> Self {
        Script {
            crc,
            body,
            stored: None,
        }
    }

    fn encode(&self) -> Vec<u8> {
        if let Some(s) = &self.stored {
            let fresh = s.len() == self.body.len() && s == &self.body
                || lzss::decompress(s, self.body.len()) == self.body;
            if fresh {
                return s.clone();
            }
        }
        let c = lzss::compress(&self.body);
        if c.len() >= self.body.len() {
            self.body.clone()
        } else {
            c
        }
    }
}

#[derive(Debug, Clone, PartialEq)]
pub struct Item {
    pub name: u32,
    pub file_id: u32,
    pub value: Value,
}

#[derive(Debug, Clone, PartialEq, Default)]
pub struct QbFile {
    pub items: Vec<Item>,
}

// ---------------------------------------------------------------- reading

struct Reader<'a> {
    d: &'a [u8],
    pos: usize,
}

impl<'a> Reader<'a> {
    fn u32(&mut self) -> Result<u32> {
        let v = self
            .d
            .get(self.pos..self.pos + 4)
            .ok_or(Error::Truncated(self.pos))?;
        self.pos += 4;
        Ok(u32::from_le_bytes(v.try_into().unwrap()))
    }

    fn f32(&mut self) -> Result<f32> {
        Ok(f32::from_bits(self.u32()?))
    }

    fn at(&self, ptr: u32, what: &str) -> Result<()> {
        if ptr as usize != self.pos {
            return Err(Error::Format(format!(
                "{what}: offset {ptr:#x} doesn't follow on at {:#x}",
                self.pos
            )));
        }
        Ok(())
    }

    fn cstr(&mut self) -> Result<Vec<u8>> {
        let rest = self.d.get(self.pos..).ok_or(Error::Truncated(self.pos))?;
        let n = rest
            .iter()
            .position(|&b| b == 0)
            .ok_or(Error::Truncated(self.pos))?;
        let s = rest[..n].to_vec();
        self.pos += n + 1;
        Ok(s)
    }

    fn align(&mut self) {
        self.pos = (self.pos + 3) & !3;
    }

    fn floats<const K: usize>(&mut self) -> Result<[f32; K]> {
        let h = self.u32()?;
        if h != 0x100 {
            return Err(Error::Format(format!("bad pair/vector header {h:#x}")));
        }
        let mut v = [0f32; K];
        for x in v.iter_mut() {
            *x = self.f32()?;
        }
        Ok(v)
    }

    /// Read a value whose 4-byte slot held `slot`.
    fn value(&mut self, t: u8, slot: u32) -> Result<Value> {
        Ok(match t {
            ty::INT => Value::Int(slot as i32),
            ty::FLOAT => Value::Float(f32::from_bits(slot)),
            ty::CHECKSUM => Value::Checksum(slot),
            _ => {
                self.at(slot, "value")?;
                match t {
                    ty::STRING | ty::LOCAL_STRING => {
                        let s = self.cstr()?;
                        self.align();
                        if t == ty::STRING {
                            Value::String(s)
                        } else {
                            Value::LocalString(s)
                        }
                    }
                    ty::PAIR => {
                        let [a, b] = self.floats::<2>()?;
                        Value::Pair(a, b)
                    }
                    ty::VECTOR => {
                        let [a, b, c] = self.floats::<3>()?;
                        Value::Vector(a, b, c)
                    }
                    ty::STRUCT => Value::Struct(self.structure()?),
                    ty::ARRAY => Value::Array(self.array()?),
                    ty::SCRIPT => {
                        let crc = self.u32()?;
                        let size = self.u32()? as usize;
                        let csize = self.u32()? as usize;
                        let stored = self
                            .d
                            .get(self.pos..self.pos + csize)
                            .ok_or(Error::Truncated(self.pos))?
                            .to_vec();
                        self.pos += csize;
                        self.align();
                        let body = if csize == size {
                            stored.clone()
                        } else {
                            lzss::decompress(&stored, size)
                        };
                        if body.len() != size {
                            return Err(Error::Format("script body decompressed short".into()));
                        }
                        Value::Script(Script {
                            crc,
                            body,
                            stored: Some(stored),
                        })
                    }
                    _ => return Err(Error::Format(format!("unknown value type {t:#x}"))),
                }
            }
        })
    }

    fn structure(&mut self) -> Result<Struct> {
        let h = self.u32()?;
        if h != 0x0001_0000 {
            return Err(Error::Format(format!(
                "bad struct header {h:#x} at {:#x}",
                self.pos - 4
            )));
        }
        let first = self.u32()?;
        let mut s = Struct::default();
        if first == 0 {
            return Ok(s);
        }
        self.at(first, "struct")?;
        loop {
            let t = self.u32()?;
            let key = self.u32()?;
            let slot = self.u32()?;
            let next = self.u32()?;
            let tb = ((t >> 8) & 0xFF) as u8;
            if t & 0xFF != 0 || tb & 1 == 0 {
                return Err(Error::Format(format!("bad struct item type {t:#x}")));
            }
            let extra = (t >> 16) & 0xFF;
            let v = if tb >> 1 == ty::SCRIPT && extra != 0 && t >> 24 == 0 {
                self.at(slot, "raw script")?;
                let n = extra as usize;
                let raw = self
                    .d
                    .get(self.pos..self.pos + n)
                    .ok_or(Error::Truncated(self.pos))?
                    .to_vec();
                self.pos += n;
                Value::RawScript(raw)
            } else if t >> 16 != 0 {
                return Err(Error::Format(format!("bad struct item type {t:#x}")));
            } else {
                self.value(tb >> 1, slot)?
            };
            s.items.push((key, v));
            if next == 0 {
                return Ok(s);
            }
            self.at(next, "struct next")?;
        }
    }

    fn array(&mut self) -> Result<Array> {
        let h = self.u32()?;
        if h & 0xFF00_FFFF != 0x100 {
            return Err(Error::Format(format!("bad array header {h:#x}")));
        }
        let t = ((h >> 16) & 0xFF) as u8;
        let n = self.u32()? as usize;
        let slot = self.u32()?;
        let mut a = Array {
            elem_type: t,
            items: Vec::with_capacity(n),
        };
        if n == 0 {
            return Ok(a);
        }
        let simple = matches!(t, ty::INT | ty::FLOAT | ty::CHECKSUM);
        if n == 1 {
            a.items.push(if simple {
                self.value(t, slot)?
            } else {
                self.array_elem(t, slot, true)?
            });
            return Ok(a);
        }
        self.at(slot, "array data")?;
        if simple {
            for _ in 0..n {
                let v = self.u32()?;
                a.items.push(self.value(t, v)?);
            }
        } else {
            let ptrs: Vec<u32> = (0..n).map(|_| self.u32()).collect::<Result<_>>()?;
            for (i, p) in ptrs.into_iter().enumerate() {
                a.items.push(self.array_elem(t, p, i + 1 == n)?);
            }
        }
        Ok(a)
    }

    fn array_elem(&mut self, t: u8, ptr: u32, last: bool) -> Result<Value> {
        if matches!(t, ty::STRING | ty::LOCAL_STRING) {
            self.at(ptr, "array string")?;
            let s = self.cstr()?;
            if last {
                self.align();
            }
            return Ok(if t == ty::STRING {
                Value::String(s)
            } else {
                Value::LocalString(s)
            });
        }
        self.value(t, ptr)
    }
}

/// Parse a struct embedded in script bytecode (offsets relative to `buf`).
pub fn parse_struct(buf: &[u8]) -> Result<(Struct, usize)> {
    let mut r = Reader { d: buf, pos: 0 };
    let s = r.structure()?;
    Ok((s, r.pos))
}

impl QbFile {
    pub fn parse(d: &[u8]) -> Result<QbFile> {
        if d.len() < 28 || d[8..28] != MAGIC {
            return Err(Error::Format("not a QB file (bad magic)".into()));
        }
        let mut r = Reader { d, pos: 28 };
        let mut items = Vec::new();
        while r.pos < d.len() {
            let t = r.u32()?;
            let name = r.u32()?;
            let file_id = r.u32()?;
            let slot = r.u32()?;
            let next = r.u32()?;
            if t & 0xFF00_FFFF != 0x400 || next != 0 {
                return Err(Error::Format(format!("bad root item at {:#x}", r.pos - 20)));
            }
            let value = r.value(((t >> 16) & 0xFF) as u8, slot)?;
            items.push(Item {
                name,
                file_id,
                value,
            });
        }
        Ok(QbFile { items })
    }

    pub fn write(&self) -> Vec<u8> {
        let mut w = Writer { out: Vec::new() };
        w.out.extend_from_slice(&[0; 8]);
        w.out.extend_from_slice(&MAGIC);
        for it in &self.items {
            w.u32(((it.value.type_id() as u32) << 16) | 0x400);
            w.u32(it.name);
            w.u32(it.file_id);
            let slot = w.slot();
            w.u32(0);
            w.value(&it.value, slot);
        }
        let n = w.out.len() as u32;
        w.out[4..8].copy_from_slice(&n.to_le_bytes());
        w.out
    }
}

// ---------------------------------------------------------------- writing

struct Writer {
    out: Vec<u8>,
}

impl Writer {
    fn u32(&mut self, v: u32) {
        self.out.extend_from_slice(&v.to_le_bytes());
    }

    /// Reserve a 4-byte slot and return its position.
    fn slot(&mut self) -> usize {
        let p = self.out.len();
        self.u32(0);
        p
    }

    fn patch(&mut self, at: usize, v: u32) {
        self.out[at..at + 4].copy_from_slice(&v.to_le_bytes());
    }

    fn here(&self) -> u32 {
        self.out.len() as u32
    }

    fn pad(&mut self) {
        while !self.out.len().is_multiple_of(4) {
            self.out.push(0);
        }
    }

    /// Write a value into `slot` (inline) or after the current position.
    fn value(&mut self, v: &Value, slot: usize) {
        match v {
            Value::Int(i) => self.patch(slot, *i as u32),
            Value::Float(f) => self.patch(slot, f.to_bits()),
            Value::Checksum(c) => self.patch(slot, *c),
            _ => {
                let h = self.here();
                self.patch(slot, h);
                self.data(v, true);
            }
        }
    }

    fn data(&mut self, v: &Value, pad_strings: bool) {
        match v {
            Value::Int(_) | Value::Float(_) | Value::Checksum(_) => unreachable!(),
            Value::String(s) | Value::LocalString(s) => {
                self.out.extend_from_slice(s);
                self.out.push(0);
                if pad_strings {
                    self.pad();
                }
            }
            Value::Pair(a, b) => {
                self.u32(0x100);
                self.u32(a.to_bits());
                self.u32(b.to_bits());
            }
            Value::Vector(a, b, c) => {
                self.u32(0x100);
                self.u32(a.to_bits());
                self.u32(b.to_bits());
                self.u32(c.to_bits());
            }
            Value::Struct(s) => self.structure(s),
            Value::Array(a) => self.array(a),
            Value::Script(s) => {
                let stored = s.encode();
                self.u32(s.crc);
                self.u32(s.body.len() as u32);
                self.u32(stored.len() as u32);
                self.out.extend_from_slice(&stored);
                self.pad();
            }
            Value::RawScript(b) => self.out.extend_from_slice(b),
        }
    }

    fn structure(&mut self, s: &Struct) {
        self.u32(0x0001_0000);
        let first = self.slot();
        if s.items.is_empty() {
            return;
        }
        let h = self.here();
        self.patch(first, h);
        for (i, (key, v)) in s.items.iter().enumerate() {
            let mut t = ((v.type_id() as u32) << 9) | 0x100;
            if let Value::RawScript(b) = v {
                t |= (b.len() as u32) << 16;
            }
            self.u32(t);
            self.u32(*key);
            let slot = self.slot();
            let next = self.slot();
            self.value(v, slot);
            if i + 1 < s.items.len() {
                let h = self.here();
                self.patch(next, h);
            }
        }
    }

    fn array(&mut self, a: &Array) {
        let t = a.elem_type;
        self.u32(((t as u32) << 16) | 0x100);
        self.u32(a.items.len() as u32);
        let slot = self.slot();
        let n = a.items.len();
        if n == 0 {
            return;
        }
        let simple = matches!(t, ty::INT | ty::FLOAT | ty::CHECKSUM);
        let is_str = matches!(t, ty::STRING | ty::LOCAL_STRING);
        if n == 1 {
            if simple {
                self.value(&a.items[0], slot);
            } else {
                let h = self.here();
                self.patch(slot, h);
                self.data(&a.items[0], true);
            }
            return;
        }
        let h = self.here();
        self.patch(slot, h);
        if simple {
            for v in &a.items {
                let s = self.slot();
                self.value(v, s);
            }
            return;
        }
        let list: Vec<usize> = (0..n).map(|_| self.slot()).collect();
        for (i, (v, s)) in a.items.iter().zip(list).enumerate() {
            let h = self.here();
            self.patch(s, h);
            self.data(v, !is_str || i + 1 == n);
        }
    }
}

/// Serialise a struct for embedding in script bytecode (offsets relative to its start).
pub fn write_struct(s: &Struct) -> Vec<u8> {
    let mut w = Writer { out: Vec::new() };
    w.structure(s);
    w.out
}
