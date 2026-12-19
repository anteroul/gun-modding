//! Script bytecode: tokenising, encoding and the script CRC.
//!
//! Jump offsets are not kept in [`Tok`]: the decoder turns them into
//! structure (`if`/`else`, `switch`/`case`, `random(@ ... @ ...)`) and the
//! encoder regenerates them:
//!
//! * `if`   (0x47 u16): from its offset field to just past the matching `else`/`endif`.
//! * `else` (0x48 u16): from its offset field to just past the matching `endif`.
//! * `case`/`default` are followed by 0x49 u16 skipping to the next label of
//!   the switch (or `endswitch`); every label but the first is preceded by
//!   0x49 u16 jumping to just past `endswitch`.
//! * `random` (0x2f/0x40/0x41): u32 n, n u16 weights, n u32 offsets (each from
//!   the end of its own field to its branch); every branch but the last ends
//!   with 0x2e u32 jumping to the end of the random.

use crate::qb::{self, Struct};
use crate::{Error, Result};

pub mod op {
    pub const NEWLINE: u8 = 0x01;
    pub const LINE: u8 = 0x02;
    pub const LBRACE: u8 = 0x03;
    pub const RBRACE: u8 = 0x04;
    pub const LBRACKET: u8 = 0x05;
    pub const RBRACKET: u8 = 0x06;
    pub const EQUALS: u8 = 0x07;
    pub const DOT: u8 = 0x08;
    pub const COMMA: u8 = 0x09;
    pub const MINUS: u8 = 0x0a;
    pub const PLUS: u8 = 0x0b;
    pub const DIVIDE: u8 = 0x0c;
    pub const MULTIPLY: u8 = 0x0d;
    pub const LPAREN: u8 = 0x0e;
    pub const RPAREN: u8 = 0x0f;
    pub const SAME_AS: u8 = 0x11;
    pub const LESS: u8 = 0x12;
    pub const LESS_EQ: u8 = 0x13;
    pub const GREATER: u8 = 0x14;
    pub const GREATER_EQ: u8 = 0x15;
    pub const NAME: u8 = 0x16;
    pub const INT: u8 = 0x17;
    pub const HEX_INT: u8 = 0x18;
    pub const FLOAT: u8 = 0x1a;
    pub const STRING: u8 = 0x1b;
    pub const LOCAL_STRING: u8 = 0x1c;
    pub const VECTOR: u8 = 0x1e;
    pub const PAIR: u8 = 0x1f;
    pub const BEGIN: u8 = 0x20;
    pub const REPEAT: u8 = 0x21;
    pub const BREAK: u8 = 0x22;
    pub const SCRIPT: u8 = 0x23;
    pub const ENDSCRIPT: u8 = 0x24;
    pub const ENDIF: u8 = 0x28;
    pub const RETURN: u8 = 0x29;
    pub const ALL_ARGS: u8 = 0x2c;
    pub const ARG: u8 = 0x2d;
    pub const JUMP: u8 = 0x2e;
    pub const RANDOM: u8 = 0x2f;
    pub const RANDOM_RANGE: u8 = 0x30;
    pub const OR: u8 = 0x32;
    pub const AND: u8 = 0x33;
    pub const NOT: u8 = 0x39;
    pub const SWITCH: u8 = 0x3c;
    pub const ENDSWITCH: u8 = 0x3d;
    pub const CASE: u8 = 0x3e;
    pub const DEFAULT: u8 = 0x3f;
    pub const RANDOM_NO_REPEAT: u8 = 0x40;
    pub const RANDOM_PERMUTE: u8 = 0x41;
    pub const COLON: u8 = 0x42;
    pub const IF: u8 = 0x47;
    pub const ELSE: u8 = 0x48;
    pub const SHORT_JUMP: u8 = 0x49;
    pub const INLINE_STRUCT: u8 = 0x4a;
}

/// Single-byte tokens with no operand, and their source spelling.
pub const SIMPLE: &[(u8, &str)] = &[
    (op::LBRACE, "{"),
    (op::RBRACE, "}"),
    (op::LBRACKET, "["),
    (op::RBRACKET, "]"),
    (op::EQUALS, "="),
    (op::DOT, "."),
    (op::COMMA, ","),
    (op::MINUS, "-"),
    (op::PLUS, "+"),
    (op::DIVIDE, "/"),
    (op::MULTIPLY, "*"),
    (op::LPAREN, "("),
    (op::RPAREN, ")"),
    (op::SAME_AS, "=="),
    (op::LESS, "<"),
    (op::LESS_EQ, "<="),
    (op::GREATER, ">"),
    (op::GREATER_EQ, ">="),
    (op::BEGIN, "begin"),
    (op::REPEAT, "repeat"),
    (op::BREAK, "break"),
    (op::ENDIF, "endif"),
    (op::RETURN, "return"),
    (op::ALL_ARGS, "<...>"),
    (op::RANDOM_RANGE, "randomrange"),
    (op::OR, "||"),
    (op::AND, "&&"),
    (op::NOT, "not"),
    (op::SWITCH, "switch"),
    (op::ENDSWITCH, "endswitch"),
    (op::CASE, "case"),
    (op::DEFAULT, "default"),
    (op::COLON, ":"),
    (op::IF, "if"),
    (op::ELSE, "else"),
];

pub const RANDOM_KINDS: &[(u8, &str)] = &[
    (op::RANDOM, "random"),
    (op::RANDOM_NO_REPEAT, "randomnorepeat"),
    (op::RANDOM_PERMUTE, "randompermute"),
];

pub fn simple_name(b: u8) -> Option<&'static str> {
    SIMPLE.iter().find(|(o, _)| *o == b).map(|(_, s)| *s)
}

/// A token without jump offsets.
#[derive(Debug, Clone, PartialEq)]
pub enum Tok {
    Newline,
    /// Any operand-less token (see [`SIMPLE`]); `If`/`Else`/`Case`/`Default`
    /// carry their implicit jumps.
    Op(u8),
    Name(u32),
    /// `<name>`: 0x2d followed by a name token.
    Arg(u32),
    Int(i32),
    HexInt(u32),
    Float(f32),
    String(Vec<u8>),
    LocalString(Vec<u8>),
    Vector([f32; 3]),
    Pair([f32; 2]),
    InlineStruct(Struct),
    /// Start of a random block: kind and per-branch weights. Followed by
    /// `RandomBranch` markers and closed by `RandomEnd`.
    Random(u8, Vec<u16>),
    RandomBranch,
    RandomEnd,
}

// ------------------------------------------------------------------ decode

/// Raw token with byte position and jump operands.
#[derive(Debug, Clone)]
struct RawTok {
    pos: usize,
    len: usize,
    tok: RawKind,
}

#[derive(Debug, Clone)]
enum RawKind {
    T(Tok),
    Jump16(u8),
    Jump32(usize),
    Random(u8, Vec<u16>, Vec<usize>), // kind, weights, branch targets
    EndScript,
}

fn rd_u16(b: &[u8], p: usize) -> Result<u16> {
    b.get(p..p + 2)
        .map(|s| u16::from_le_bytes([s[0], s[1]]))
        .ok_or(Error::Truncated(p))
}

fn rd_u32(b: &[u8], p: usize) -> Result<u32> {
    b.get(p..p + 4)
        .map(|s| u32::from_le_bytes(s.try_into().unwrap()))
        .ok_or(Error::Truncated(p))
}

fn rd_f32(b: &[u8], p: usize) -> Result<f32> {
    rd_u32(b, p).map(f32::from_bits)
}

fn raw_tokens(b: &[u8]) -> Result<Vec<RawTok>> {
    let mut out = Vec::new();
    let mut i = 0;
    while i < b.len() {
        let start = i;
        let t = b[i];
        i += 1;
        let kind = match t {
            op::NEWLINE => RawKind::T(Tok::Newline),
            op::NAME => {
                i += 4;
                RawKind::T(Tok::Name(rd_u32(b, start + 1)?))
            }
            op::ARG => {
                if b.get(i) != Some(&op::NAME) {
                    return Err(Error::Format(format!(
                        "arg marker without name at {start:#x}"
                    )));
                }
                i += 5;
                RawKind::T(Tok::Arg(rd_u32(b, start + 2)?))
            }
            op::INT => {
                i += 4;
                RawKind::T(Tok::Int(rd_u32(b, start + 1)? as i32))
            }
            op::HEX_INT => {
                i += 4;
                RawKind::T(Tok::HexInt(rd_u32(b, start + 1)?))
            }
            op::FLOAT => {
                i += 4;
                RawKind::T(Tok::Float(rd_f32(b, start + 1)?))
            }
            op::VECTOR => {
                i += 12;
                RawKind::T(Tok::Vector([
                    rd_f32(b, start + 1)?,
                    rd_f32(b, start + 5)?,
                    rd_f32(b, start + 9)?,
                ]))
            }
            op::PAIR => {
                i += 8;
                RawKind::T(Tok::Pair([rd_f32(b, start + 1)?, rd_f32(b, start + 5)?]))
            }
            op::STRING | op::LOCAL_STRING => {
                let n = rd_u32(b, i)? as usize;
                i += 4;
                let s = b.get(i..i + n).ok_or(Error::Truncated(i))?;
                if n == 0 || s[n - 1] != 0 || s[..n - 1].contains(&0) {
                    return Err(Error::Format(format!("odd string at {start:#x}")));
                }
                let s = s[..n - 1].to_vec();
                i += n;
                RawKind::T(if t == op::STRING {
                    Tok::String(s)
                } else {
                    Tok::LocalString(s)
                })
            }
            op::IF | op::ELSE | op::SHORT_JUMP => {
                let off = rd_u16(b, i)? as usize;
                i += 2;
                {
                    let _ = off;
                    RawKind::Jump16(t)
                }
            }
            op::JUMP => {
                let off = rd_u32(b, i)? as usize;
                i += 4;
                RawKind::Jump32(i + off)
            }
            op::RANDOM | op::RANDOM_NO_REPEAT | op::RANDOM_PERMUTE => {
                let n = rd_u32(b, i)? as usize;
                i += 4;
                if n == 0 || n > 1000 {
                    return Err(Error::Format(format!("bad random count at {start:#x}")));
                }
                let mut w = Vec::with_capacity(n);
                for _ in 0..n {
                    w.push(rd_u16(b, i)?);
                    i += 2;
                }
                let mut tg = Vec::with_capacity(n);
                for _ in 0..n {
                    let off = rd_u32(b, i)? as usize;
                    i += 4;
                    tg.push(i + off);
                }
                RawKind::Random(t, w, tg)
            }
            op::INLINE_STRUCT => {
                let n = rd_u16(b, i)? as usize;
                i += 2;
                i = (i + 3) & !3;
                let blob = b.get(i..i + n).ok_or(Error::Truncated(i))?;
                let (s, used) = qb::parse_struct(blob)?;
                if used != n {
                    return Err(Error::Format(format!(
                        "inline struct size mismatch at {start:#x}"
                    )));
                }
                i += n;
                RawKind::T(Tok::InlineStruct(s))
            }
            op::ENDSCRIPT => RawKind::EndScript,
            t if simple_name(t).is_some() => RawKind::T(Tok::Op(t)),
            t => {
                return Err(Error::Format(format!(
                    "unknown token {t:#04x} at {start:#x}"
                )))
            }
        };
        out.push(RawTok {
            pos: start,
            len: i - start,
            tok: kind,
        });
    }
    Ok(out)
}

/// Decode a script body into structural tokens. Fails if the body ends
/// oddly or uses jumps in a way the encoder wouldn't regenerate; callers can
/// then fall back to the raw bytes.
pub fn decode(body: &[u8]) -> Result<Vec<Tok>> {
    let raw = raw_tokens(body)?;
    match raw.last() {
        Some(RawTok {
            tok: RawKind::EndScript,
            ..
        }) => {}
        _ => return Err(Error::Format("script doesn't end with endscript".into())),
    }
    let n_raw = raw.len() - 1;
    // Random branch starts and ends, by position: (random id, is_end).
    let mut events: std::collections::HashMap<usize, Vec<(usize, bool)>> = Default::default();
    for (idx, r) in raw.iter().enumerate() {
        if let RawKind::Random(_, _, targets) = &r.tok {
            for &t in targets {
                events.entry(t).or_default().push((idx, false));
            }
            // Branch 0 ends with a jump to the end of the random, right
            // before branch 1 starts. A single-branch random has no jumps;
            // close it after the branch's first token (the placement doesn't
            // change the encoding).
            let end = if targets.len() > 1 {
                raw.iter()
                    .find_map(|x| match x.tok {
                        RawKind::Jump32(t) if x.pos + x.len == targets[1] => Some(t),
                        _ => None,
                    })
                    .ok_or_else(|| Error::Format("random branch without jump".into()))?
            } else {
                raw.iter()
                    .find(|x| x.pos == targets[0])
                    .map_or(targets[0], |x| x.pos + x.len)
            };
            events.entry(end).or_default().push((idx, true));
        }
    }
    // Emit the events at `pos` in an order that nests: the innermost open
    // random's next branch, else its end, repeatedly.
    let mut stack: Vec<usize> = Vec::new();
    let mut flush = |pos: usize, out: &mut Vec<Tok>, stack: &mut Vec<usize>| -> Result<()> {
        let Some(mut ev) = events.remove(&pos) else {
            return Ok(());
        };
        while !ev.is_empty() {
            let top = *stack
                .last()
                .ok_or_else(|| Error::Format("random markers don't nest".into()))?;
            if let Some(i) = ev.iter().position(|&(id, end)| id == top && !end) {
                ev.remove(i);
                out.push(Tok::RandomBranch);
            } else if let Some(i) = ev.iter().position(|&(id, end)| id == top && end) {
                ev.remove(i);
                out.push(Tok::RandomEnd);
                stack.pop();
            } else {
                return Err(Error::Format("random markers don't nest".into()));
            }
        }
        Ok(())
    };
    let mut out = Vec::with_capacity(raw.len());
    for (idx, r) in raw[..n_raw].iter().enumerate() {
        flush(r.pos, &mut out, &mut stack)?;
        match &r.tok {
            RawKind::T(t) => out.push(t.clone()),
            RawKind::Jump16(o) if *o == op::SHORT_JUMP => {} // implicit
            RawKind::Jump16(o) => out.push(Tok::Op(*o)),
            RawKind::Jump32(_) => {} // implicit
            RawKind::Random(k, w, _) => {
                out.push(Tok::Random(*k, w.clone()));
                stack.push(idx);
            }
            RawKind::EndScript => unreachable!(),
        }
    }
    flush(raw[n_raw].pos, &mut out, &mut stack)?;
    if !stack.is_empty() || !events.is_empty() {
        return Err(Error::Format("random blocks don't close".into()));
    }
    // Branch counts must match the weights.
    let mut counts: Vec<(usize, usize)> = Vec::new();
    for t in &out {
        match t {
            Tok::Random(_, w) => counts.push((w.len(), 0)),
            Tok::RandomBranch => counts.last_mut().unwrap().1 += 1,
            Tok::RandomEnd => {
                let (n, seen) = counts.pop().unwrap();
                if n != seen {
                    return Err(Error::Format("random branch count mismatch".into()));
                }
            }
            _ => {}
        }
    }
    Ok(out)
}

// ------------------------------------------------------------------ encode

enum Fix {
    /// u16 at `at`, relative to `at`, to label.
    Rel16 { at: usize, label: usize },
    /// u32 at `at`, relative to `at + 4`, to label.
    Rel32 { at: usize, label: usize },
}

struct Enc {
    out: Vec<u8>,
    labels: Vec<Option<usize>>,
    fixes: Vec<Fix>,
}

impl Enc {
    fn label(&mut self) -> usize {
        self.labels.push(None);
        self.labels.len() - 1
    }
    fn place(&mut self, l: usize) {
        self.labels[l] = Some(self.out.len());
    }
    fn byte(&mut self, b: u8) {
        self.out.push(b);
    }
    fn u32(&mut self, v: u32) {
        self.out.extend_from_slice(&v.to_le_bytes());
    }
    fn jump16(&mut self, opc: u8, label: usize) {
        self.byte(opc);
        let at = self.out.len();
        self.out.extend_from_slice(&[0, 0]);
        self.fixes.push(Fix::Rel16 { at, label });
    }
}

struct IfFrame {
    next: usize, // label for the jump of the current if/else
}

struct SwitchFrame {
    end: usize,                  // label just past endswitch
    pending_skip: Option<usize>, // label for the previous case's skip jump
    labels_seen: usize,
}

struct RandomFrame {
    end: usize,
    targets: Vec<usize>,
    branch: usize,
}

/// Encode structural tokens (without the trailing endscript) into a body.
pub fn encode(toks: &[Tok]) -> Result<Vec<u8>> {
    let mut e = Enc {
        out: Vec::new(),
        labels: Vec::new(),
        fixes: Vec::new(),
    };
    let mut ifs: Vec<IfFrame> = Vec::new();
    let mut switches: Vec<SwitchFrame> = Vec::new();
    let mut randoms: Vec<RandomFrame> = Vec::new();
    for t in toks {
        match t {
            Tok::Newline => e.byte(op::NEWLINE),
            Tok::Op(op::IF) => {
                let l = e.label();
                e.jump16(op::IF, l);
                ifs.push(IfFrame { next: l });
            }
            Tok::Op(op::ELSE) => {
                let f = ifs
                    .last_mut()
                    .ok_or_else(|| Error::Format("else without if".into()))?;
                let l = e.labels.len();
                e.labels.push(None);
                let prev = std::mem::replace(&mut f.next, l);
                e.jump16(op::ELSE, l);
                e.place(prev);
            }
            Tok::Op(op::ENDIF) => {
                let f = ifs
                    .pop()
                    .ok_or_else(|| Error::Format("endif without if".into()))?;
                e.byte(op::ENDIF);
                e.place(f.next);
            }
            Tok::Op(op::SWITCH) => {
                e.byte(op::SWITCH);
                let end = e.label();
                switches.push(SwitchFrame {
                    end,
                    pending_skip: None,
                    labels_seen: 0,
                });
            }
            Tok::Op(o @ (op::CASE | op::DEFAULT)) => {
                let f = switches
                    .last_mut()
                    .ok_or_else(|| Error::Format("case outside switch".into()))?;
                let end = f.end;
                let first = f.labels_seen == 0;
                f.labels_seen += 1;
                let pending = f.pending_skip.take();
                if !first {
                    e.jump16(op::SHORT_JUMP, end);
                }
                if let Some(p) = pending {
                    e.place(p);
                }
                e.byte(*o);
                let skip = e.label();
                e.jump16(op::SHORT_JUMP, skip);
                switches.last_mut().unwrap().pending_skip = Some(skip);
            }
            Tok::Op(op::ENDSWITCH) => {
                let f = switches
                    .pop()
                    .ok_or_else(|| Error::Format("endswitch without switch".into()))?;
                if let Some(p) = f.pending_skip {
                    e.place(p);
                }
                e.byte(op::ENDSWITCH);
                e.place(f.end);
            }
            Tok::Op(o) => e.byte(*o),
            Tok::Name(c) => {
                e.byte(op::NAME);
                e.u32(*c);
            }
            Tok::Arg(c) => {
                e.byte(op::ARG);
                e.byte(op::NAME);
                e.u32(*c);
            }
            Tok::Int(v) => {
                e.byte(op::INT);
                e.u32(*v as u32);
            }
            Tok::HexInt(v) => {
                e.byte(op::HEX_INT);
                e.u32(*v);
            }
            Tok::Float(v) => {
                e.byte(op::FLOAT);
                e.u32(v.to_bits());
            }
            Tok::Vector(v) => {
                e.byte(op::VECTOR);
                v.iter().for_each(|x| e.u32(x.to_bits()));
            }
            Tok::Pair(v) => {
                e.byte(op::PAIR);
                v.iter().for_each(|x| e.u32(x.to_bits()));
            }
            Tok::String(s) | Tok::LocalString(s) => {
                e.byte(if matches!(t, Tok::String(_)) {
                    op::STRING
                } else {
                    op::LOCAL_STRING
                });
                e.u32(s.len() as u32 + 1);
                e.out.extend_from_slice(s);
                e.byte(0);
            }
            Tok::InlineStruct(s) => {
                let blob = qb::write_struct(s);
                if blob.len() > u16::MAX as usize {
                    return Err(Error::Format("inline struct too large".into()));
                }
                e.byte(op::INLINE_STRUCT);
                e.out.extend_from_slice(&(blob.len() as u16).to_le_bytes());
                while !e.out.len().is_multiple_of(4) {
                    e.byte(0);
                }
                e.out.extend_from_slice(&blob);
            }
            Tok::Random(kind, weights) => {
                e.byte(*kind);
                e.u32(weights.len() as u32);
                for w in weights {
                    e.out.extend_from_slice(&w.to_le_bytes());
                }
                let mut targets = Vec::new();
                for _ in weights {
                    let l = e.label();
                    let at = e.out.len();
                    e.u32(0);
                    e.fixes.push(Fix::Rel32 { at, label: l });
                    targets.push(l);
                }
                let end = e.label();
                randoms.push(RandomFrame {
                    end,
                    targets,
                    branch: 0,
                });
            }
            Tok::RandomBranch => {
                let f = randoms
                    .last_mut()
                    .ok_or_else(|| Error::Format("@ outside random".into()))?;
                if f.branch >= f.targets.len() {
                    return Err(Error::Format("more random branches than weights".into()));
                }
                let (end, target, not_first) = (f.end, f.targets[f.branch], f.branch > 0);
                f.branch += 1;
                if not_first {
                    e.byte(op::JUMP);
                    let at = e.out.len();
                    e.u32(0);
                    e.fixes.push(Fix::Rel32 { at, label: end });
                }
                e.place(target);
            }
            Tok::RandomEnd => {
                let f = randoms
                    .pop()
                    .ok_or_else(|| Error::Format("unbalanced random".into()))?;
                if f.branch != f.targets.len() {
                    return Err(Error::Format(
                        "random branch count doesn't match weights".into(),
                    ));
                }
                e.place(f.end);
            }
        }
    }
    if !ifs.is_empty() || !switches.is_empty() || !randoms.is_empty() {
        return Err(Error::Format(
            "unclosed if/switch/random at endscript".into(),
        ));
    }
    e.byte(op::ENDSCRIPT);
    for f in &e.fixes {
        let (at, label, rel) = match *f {
            Fix::Rel16 { at, label } => (at, label, at),
            Fix::Rel32 { at, label } => (at, label, at + 4),
        };
        let target = e.labels[label].ok_or_else(|| Error::Format("unplaced jump label".into()))?;
        let off = target
            .checked_sub(rel)
            .ok_or_else(|| Error::Format("backward jump".into()))?;
        match f {
            Fix::Rel16 { .. } => {
                let off =
                    u16::try_from(off).map_err(|_| Error::Format("jump too far for u16".into()))?;
                e.out[at..at + 2].copy_from_slice(&off.to_le_bytes());
            }
            Fix::Rel32 { .. } => e.out[at..at + 4].copy_from_slice(&(off as u32).to_le_bytes()),
        }
    }
    Ok(e.out)
}

/// The CRC stored in front of each script: qbkey-style CRC (no final XOR)
/// over every token except newlines and the final endscript.
pub fn crc(body: &[u8]) -> Result<u32> {
    let mut data = Vec::with_capacity(body.len());
    for r in raw_tokens(body)? {
        if matches!(r.tok, RawKind::T(Tok::Newline) | RawKind::EndScript) {
            continue;
        }
        data.extend_from_slice(&body[r.pos..r.pos + r.len]);
    }
    Ok(crate::checksum::crc_raw(&data))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn if_else_switch_random_roundtrip() {
        use Tok::*;
        let toks = vec![
            Newline,
            Op(op::IF),
            Name(1),
            Newline,
            Name(2),
            Newline,
            Op(op::ELSE),
            Newline,
            Name(3),
            Newline,
            Op(op::ENDIF),
            Newline,
            Op(op::SWITCH),
            Arg(5),
            Newline,
            Op(op::CASE),
            Name(6),
            Newline,
            Name(7),
            Newline,
            Op(op::CASE),
            Name(8),
            Newline,
            Op(op::DEFAULT),
            Newline,
            Name(9),
            Newline,
            Op(op::ENDSWITCH),
            Newline,
            Name(10),
            Op(op::EQUALS),
            Random(op::RANDOM, vec![1, 2]),
            RandomBranch,
            Int(1),
            RandomBranch,
            Int(2),
            RandomEnd,
            Newline,
        ];
        let body = encode(&toks).unwrap();
        assert_eq!(decode(&body).unwrap(), toks);
    }
}
