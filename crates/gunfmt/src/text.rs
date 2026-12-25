//! QScript-style text for QB files: `decompile` (QbFile -> text) and
//! `compile` (text -> QbFile).
//!
//! ```text
//! #fileid scripts\gun_params.qb       ; file id stamped on following items
//! some_int = 5
//! some_float = 1.5
//! some_vec = (1.0, 2.0, 3.0)
//! some_struct = { name = "x" flag other = [ 1 2 3 ] }
//! script do_thing
//!     if (<a> = 1)
//!         printf "hello"
//!     endif
//! endscript
//! ```
//!
//! Names are written bare when they're plain identifiers, as `#"any text"`
//! otherwise, and as `#0x1234abcd` when the name is unknown. Inside scripts
//! newlines are significant (each one is a newline token); everywhere else
//! whitespace is free. `{ }` in a script is a token-built struct, while
//! `#{ }` is a precompiled one; both are found in the shipped scripts.
//! A script that can't be expressed exactly is written as
//! `script name #raw "hex..."`.

use crate::checksum::qbkey;
use crate::dbg::Symbols;
use crate::qb::{ty, Array, Item, QbFile, Script, Struct, Value};
use crate::script::{self, op, Tok};
use crate::{Error, Result};

const KEYWORDS: &[&str] = &[
    "script",
    "endscript",
    "begin",
    "repeat",
    "break",
    "endif",
    "return",
    "randomrange",
    "not",
    "switch",
    "endswitch",
    "case",
    "default",
    "if",
    "else",
    "random",
    "randomnorepeat",
    "randompermute",
];

fn is_keyword(s: &str) -> bool {
    KEYWORDS.iter().any(|k| k.eq_ignore_ascii_case(s))
}

fn is_ident(s: &str) -> bool {
    let mut c = s.chars();
    matches!(c.next(), Some(ch) if ch.is_ascii_alphabetic() || ch == '_')
        && c.all(|ch| ch.is_ascii_alphanumeric() || ch == '_')
}

// ================================================================= printing

pub struct Decompiler<'a> {
    pub syms: &'a Symbols,
    /// Scripts that had to be written as raw hex.
    pub raw_scripts: usize,
}

fn fmt_f32(f: f32) -> String {
    if f.is_finite() {
        format!("{f:?}")
    } else {
        format!("#f0x{:08x}", f.to_bits())
    }
}

fn hex(b: &[u8]) -> String {
    b.iter().map(|x| format!("{x:02x}")).collect()
}

fn fmt_str(s: &[u8], quote: u8) -> String {
    let plain = s
        .iter()
        .all(|&b| b != quote && b != 0 && b != b'\n' && b != b'\r');
    if plain {
        let q = quote as char;
        format!("{q}{}{q}", s.iter().map(|&b| b as char).collect::<String>())
    } else {
        let tag = if quote == b'"' { 's' } else { 'l' };
        format!("#{tag}\"{}\"", hex(s))
    }
}

impl<'a> Decompiler<'a> {
    pub fn new(syms: &'a Symbols) -> Self {
        Decompiler {
            syms,
            raw_scripts: 0,
        }
    }

    pub fn name(&self, c: u32) -> String {
        if let Some(n) = self.syms.get(c) {
            if qbkey(n) == c {
                if is_ident(n) && !is_keyword(n) {
                    return n.to_string();
                }
                if !n.contains('"') && !n.contains('\n') {
                    return format!("#\"{n}\"");
                }
            }
        }
        format!("#0x{c:08x}")
    }

    pub fn decompile(&mut self, q: &QbFile) -> String {
        let mut out = String::new();
        let mut file_id = None;
        for it in &q.items {
            if file_id != Some(it.file_id) {
                out.push_str(&format!("#fileid {}\n", self.name(it.file_id)));
                file_id = Some(it.file_id);
            }
            match &it.value {
                Value::Script(s) => {
                    out.push('\n');
                    self.script(&mut out, it.name, s);
                    out.push('\n');
                }
                v => {
                    out.push_str(&self.name(it.name));
                    out.push_str(" = ");
                    self.value(&mut out, v, 0);
                    out.push('\n');
                }
            }
        }
        out
    }

    fn indent(out: &mut String, n: usize) {
        for _ in 0..n {
            out.push_str("    ");
        }
    }

    /// Short scalar-only containers go on one line.
    fn is_short(&self, v: &Value) -> bool {
        let mut s = String::new();
        let scalar = |v: &Value| {
            !matches!(
                v,
                Value::Struct(_) | Value::Array(_) | Value::Script(_) | Value::RawScript(_)
            )
        };
        let ok = match v {
            Value::Struct(st) => st.items.iter().all(|(_, v)| scalar(v)),
            Value::Array(a) => a.items.iter().all(scalar),
            _ => true,
        };
        if !ok {
            return false;
        }
        self.value_inline(&mut s, v);
        s.len() <= 80
    }

    fn value_inline(&self, out: &mut String, v: &Value) {
        match v {
            Value::Struct(s) => {
                out.push('{');
                for (k, v) in &s.items {
                    out.push(' ');
                    if *k != 0 {
                        out.push_str(&self.name(*k));
                        out.push('=');
                    }
                    self.value_inline(out, v);
                }
                out.push_str(" }");
            }
            Value::Array(a) => {
                out.push('[');
                for v in &a.items {
                    out.push(' ');
                    self.value_inline(out, v);
                }
                out.push_str(" ]");
            }
            v => self.scalar(out, v),
        }
    }

    fn scalar(&self, out: &mut String, v: &Value) {
        match v {
            Value::Int(i) => out.push_str(&i.to_string()),
            Value::Float(f) => out.push_str(&fmt_f32(*f)),
            Value::String(s) => out.push_str(&fmt_str(s, b'"')),
            Value::LocalString(s) => out.push_str(&fmt_str(s, b'\'')),
            Value::Pair(a, b) => out.push_str(&format!("({}, {})", fmt_f32(*a), fmt_f32(*b))),
            Value::Vector(a, b, c) => out.push_str(&format!(
                "({}, {}, {})",
                fmt_f32(*a),
                fmt_f32(*b),
                fmt_f32(*c)
            )),
            Value::Checksum(c) => out.push_str(&self.name(*c)),
            Value::RawScript(b) => out.push_str(&format!("#rawscript \"{}\"", hex(b))),
            Value::Struct(_) | Value::Array(_) | Value::Script(_) => unreachable!(),
        }
    }

    fn value(&self, out: &mut String, v: &Value, depth: usize) {
        match v {
            Value::Struct(s) if !self.is_short(v) => {
                out.push_str("{\n");
                for (k, v) in &s.items {
                    Self::indent(out, depth + 1);
                    if *k != 0 {
                        out.push_str(&self.name(*k));
                        out.push_str(" = ");
                    }
                    self.value(out, v, depth + 1);
                    out.push('\n');
                }
                Self::indent(out, depth);
                out.push('}');
            }
            Value::Array(a) if !self.is_short(v) => {
                out.push_str("[\n");
                for v in &a.items {
                    Self::indent(out, depth + 1);
                    self.value(out, v, depth + 1);
                    out.push('\n');
                }
                Self::indent(out, depth);
                out.push(']');
            }
            Value::Script(_) => unreachable!("scripts only appear at the root"),
            v => self.value_inline(out, v),
        }
    }

    /// Structured text for a script body, or why it can't be written exactly.
    pub fn script_text(&self, body: &[u8]) -> std::result::Result<String, String> {
        let toks = script::decode(body).map_err(|e| format!("decode: {e}\n{}", hex(body)))?;
        let text = self.script_tokens(&toks);
        // Only use the structured form if it compiles back exactly.
        let src = format!("script x{text}endscript\n");
        let back = compile(&src).map_err(|e| format!("compile: {e}\n{src}"))?;
        match back.items.first().map(|i| &i.value) {
            Some(Value::Script(b)) if b.body == body => Ok(text),
            Some(Value::Script(b)) => {
                let at = b
                    .body
                    .iter()
                    .zip(body)
                    .position(|(x, y)| x != y)
                    .unwrap_or(b.body.len().min(body.len()));
                Err(format!(
                    "mismatch at {at:#x}: ours {} vs {}\n{src}",
                    hex(&b.body[at.saturating_sub(8)..(at + 16).min(b.body.len())]),
                    hex(&body[at.saturating_sub(8)..(at + 16).min(body.len())])
                ))
            }
            _ => Err("no script".into()),
        }
    }

    fn script(&mut self, out: &mut String, name: u32, s: &Script) {
        let text = self.script_text(&s.body).ok();
        out.push_str("script ");
        out.push_str(&self.name(name));
        match text {
            Some(t) => {
                let computed = script::crc(&s.body).ok();
                if computed != Some(s.crc) {
                    out.push_str(&format!(" #crc 0x{:08x}", s.crc));
                }
                out.push_str(&t);
            }
            None => {
                self.raw_scripts += 1;
                out.push_str(&format!(" #crc 0x{:08x} #raw\n", s.crc));
                for chunk in s.body.chunks(48) {
                    out.push_str(&format!("    \"{}\"\n", hex(chunk)));
                }
            }
        }
        out.push_str("endscript\n");
    }

    fn piece(&self, t: &Tok) -> String {
        match t {
            Tok::Newline | Tok::RandomBranch | Tok::RandomEnd => unreachable!(),
            Tok::Op(o) => script::simple_name(*o).unwrap_or("?").to_string(),
            Tok::Name(c) => self.name(*c),
            Tok::Arg(c) => format!("<{}>", self.name(*c)),
            Tok::Int(i) => i.to_string(),
            Tok::HexInt(h) => format!("0x{h:x}"),
            Tok::Float(f) => fmt_f32(*f),
            Tok::String(s) => fmt_str(s, b'"'),
            Tok::LocalString(s) => fmt_str(s, b'\''),
            Tok::Vector([a, b, c]) => {
                format!("({}, {}, {})", fmt_f32(*a), fmt_f32(*b), fmt_f32(*c))
            }
            Tok::Pair([a, b]) => format!("({}, {})", fmt_f32(*a), fmt_f32(*b)),
            Tok::InlineStruct(s) => {
                let mut o = String::from("#");
                self.value_inline(&mut o, &Value::Struct(s.clone()));
                o
            }
            Tok::Random(k, _) => {
                let n = script::RANDOM_KINDS
                    .iter()
                    .find(|(o, _)| o == k)
                    .map_or("random", |x| x.1);
                format!("{n}(")
            }
        }
    }

    /// Render script tokens; newline tokens become line breaks.
    fn script_tokens(&self, toks: &[Tok]) -> String {
        let mut out = String::new();
        let mut depth: i32 = 1;
        let mut line: Vec<String> = Vec::new();
        let mut line_depth = depth;
        let mut at_line_start = true;
        // Weight stack for pending random branches.
        let mut weights: Vec<(Vec<u16>, usize)> = Vec::new();
        let flush = |out: &mut String, line: &mut Vec<String>, d: i32| {
            if !line.is_empty() {
                // `script name` sits on the first line already.
                if !out.is_empty() {
                    Self::indent(out, d.max(0) as usize);
                } else {
                    out.push(' ');
                }
                out.push_str(&join_pieces(line));
            }
            line.clear();
        };
        for t in toks {
            let (before, after) = match t {
                Tok::Op(op::IF) | Tok::Op(op::BEGIN) => (0, 1),
                Tok::Op(op::ELSE) | Tok::Op(op::CASE) | Tok::Op(op::DEFAULT) => (-1, 1),
                Tok::Op(op::ENDIF) | Tok::Op(op::REPEAT) => (-1, 0),
                Tok::Op(op::SWITCH) => (0, 2),
                Tok::Op(op::ENDSWITCH) => (-2, 0),
                _ => (0, 0),
            };
            depth += before;
            if at_line_start {
                line_depth = depth;
                at_line_start = false;
            }
            depth += after;
            match t {
                Tok::Newline => {
                    flush(&mut out, &mut line, line_depth);
                    out.push('\n');
                    at_line_start = true;
                }
                Tok::Random(_, w) => {
                    line.push(self.piece(t));
                    weights.push((w.clone(), 0));
                }
                Tok::RandomBranch => {
                    let (w, i) = weights.last_mut().expect("branch outside random");
                    let wt = w.get(*i).copied().unwrap_or(1);
                    *i += 1;
                    line.push(if wt == 1 {
                        "@".into()
                    } else {
                        format!("@*{wt}")
                    });
                }
                Tok::RandomEnd => {
                    weights.pop();
                    line.push(")".into());
                }
                t => line.push(self.piece(t)),
            }
        }
        flush(&mut out, &mut line, line_depth);
        if !out.ends_with('\n') {
            out.push(' ');
        }
        out
    }
}

/// Join token texts with spaces, gluing where it reads better and is safe.
fn join_pieces(p: &[String]) -> String {
    let mut s = String::new();
    for (i, cur) in p.iter().enumerate() {
        if i > 0 {
            let prev = &p[i - 1];
            if !glue(prev, cur) {
                s.push(' ');
            }
        }
        s.push_str(cur);
    }
    s
}

fn glue(prev: &str, cur: &str) -> bool {
    const OPS: &str = "=<>|&-+*/@.#:!";
    let (Some(a), Some(b)) = (prev.chars().last(), cur.chars().next()) else {
        return false;
    };
    let is_arg =
        |s: &str| s.starts_with('<') && s.ends_with('>') && s.len() > 2 && s != "<=" && s != ">=";
    let glue_after = matches!(prev, "=" | ":" | "." | "(");
    let glue_before = matches!(cur, "=" | ":" | "." | "," | ")");
    if !(glue_after || glue_before) {
        return false;
    }
    // Never let two operator characters touch (`= =` must not become `==`),
    // and keep `.` away from numbers so `. 5` doesn't read as `.5`.
    let danger = OPS.contains(a)
        && OPS.contains(b)
        && !(is_arg(prev) && b != '>' || is_arg(cur) && a != '<');
    if danger {
        return false;
    }
    if prev == "." && (b.is_ascii_digit() || b == '-') {
        return false;
    }
    if prev == "(" && cur.starts_with("@") {
        return false;
    }
    true
}

// ================================================================= lexing

#[derive(Debug, Clone, PartialEq)]
enum Lx {
    Nl,
    Ident(String),
    Key(u32),
    Int(i64),
    Hex(u32),
    Float(f32),
    Str(Vec<u8>),
    LStr(Vec<u8>),
    Arg(u32),
    AllArgs,
    Punct(&'static str),
    HashBrace,
    At(u16),
    Directive(String),
    Eof,
}

const PUNCTS: &[&str] = &[
    "==", "<=", ">=", "||", "&&", "{", "}", "[", "]", "=", ".", ",", "-", "+", "/", "*", "(", ")",
    "<", ">", ":",
];

struct Lexer<'a> {
    s: &'a [u8],
    i: usize,
    line: usize,
}

impl<'a> Lexer<'a> {
    fn err(&self, m: impl std::fmt::Display) -> Error {
        Error::Format(format!("line {}: {m}", self.line))
    }

    fn peek(&self, k: usize) -> u8 {
        self.s.get(self.i + k).copied().unwrap_or(0)
    }

    fn ident_at(&self, at: usize) -> usize {
        let mut j = at;
        while j < self.s.len() && (self.s[j].is_ascii_alphanumeric() || self.s[j] == b'_') {
            j += 1;
        }
        j
    }

    fn quoted(&mut self, q: u8) -> Result<Vec<u8>> {
        // self.i at opening quote
        let start = self.i + 1;
        let mut j = start;
        while j < self.s.len() && self.s[j] != q {
            if self.s[j] == b'\n' {
                return Err(self.err("unterminated string"));
            }
            j += 1;
        }
        if j >= self.s.len() {
            return Err(self.err("unterminated string"));
        }
        let text = std::str::from_utf8(&self.s[start..j]).map_err(|_| self.err("invalid UTF-8"))?;
        self.i = j + 1;
        text.chars()
            .map(|c| {
                u8::try_from(c as u32)
                    .map_err(|_| self.err(format!("character {c:?} isn't Latin-1")))
            })
            .collect()
    }

    fn unhex(&self, b: &[u8]) -> Result<Vec<u8>> {
        if !b.len().is_multiple_of(2) {
            return Err(self.err("odd-length hex string"));
        }
        b.chunks(2)
            .map(|c| {
                std::str::from_utf8(c)
                    .ok()
                    .and_then(|s| u8::from_str_radix(s, 16).ok())
                    .ok_or_else(|| self.err("bad hex string"))
            })
            .collect()
    }

    fn number(&mut self) -> Result<Lx> {
        let start = self.i;
        if self.peek(0) == b'-' {
            self.i += 1;
        }
        if self.peek(0) == b'0' && matches!(self.peek(1), b'x' | b'X') {
            let j = self.ident_at(self.i + 2);
            let txt = std::str::from_utf8(&self.s[self.i + 2..j]).unwrap();
            let v = u32::from_str_radix(txt, 16).map_err(|_| self.err("bad hex number"))?;
            let neg = start != self.i;
            self.i = j;
            return Ok(if neg {
                Lx::Int(-(v as i64))
            } else {
                Lx::Hex(v)
            });
        }
        let mut float = false;
        while self.peek(0).is_ascii_digit() {
            self.i += 1;
        }
        if self.peek(0) == b'.' && self.peek(1).is_ascii_digit() {
            float = true;
            self.i += 1;
            while self.peek(0).is_ascii_digit() {
                self.i += 1;
            }
        }
        if matches!(self.peek(0), b'e' | b'E')
            && (self.peek(1).is_ascii_digit()
                || matches!(self.peek(1), b'-' | b'+') && self.peek(2).is_ascii_digit())
        {
            float = true;
            self.i += 2;
            while self.peek(0).is_ascii_digit() {
                self.i += 1;
            }
        }
        let txt = std::str::from_utf8(&self.s[start..self.i]).unwrap();
        if float {
            txt.parse::<f32>()
                .map(Lx::Float)
                .map_err(|_| self.err("bad float"))
        } else {
            txt.parse::<i64>()
                .map(Lx::Int)
                .map_err(|_| self.err("bad integer"))
        }
    }

    /// `<name>`, `<#0x..>`, `<#"..">` or `<...>` starting at self.i, if present.
    fn arg(&mut self) -> Result<Option<Lx>> {
        if self.s[self.i..].starts_with(b"<...>") {
            self.i += 5;
            return Ok(Some(Lx::AllArgs));
        }
        let c = self.peek(1);
        if c.is_ascii_alphabetic() || c == b'_' {
            let j = self.ident_at(self.i + 1);
            if self.s.get(j) == Some(&b'>') {
                let name = std::str::from_utf8(&self.s[self.i + 1..j]).unwrap();
                self.i = j + 1;
                return Ok(Some(Lx::Arg(qbkey(name))));
            }
        } else if c == b'#' {
            let save = self.i;
            self.i += 1;
            if let Lx::Key(k) = self.hash()? {
                if self.peek(0) == b'>' {
                    self.i += 1;
                    return Ok(Some(Lx::Arg(k)));
                }
            }
            self.i = save;
        }
        Ok(None)
    }

    /// Tokens starting with `#`.
    fn hash(&mut self) -> Result<Lx> {
        let c = self.peek(1);
        if c == b'{' {
            self.i += 2;
            return Ok(Lx::HashBrace);
        }
        if c == b'"' {
            self.i += 1;
            let s = self.quoted(b'"')?;
            let s: String = s.iter().map(|&b| b as char).collect();
            return Ok(Lx::Key(qbkey(&s)));
        }
        if c == b'0' && matches!(self.peek(2), b'x' | b'X') {
            let j = self.ident_at(self.i + 3);
            let v = u32::from_str_radix(std::str::from_utf8(&self.s[self.i + 3..j]).unwrap(), 16)
                .map_err(|_| self.err("bad #0x checksum"))?;
            self.i = j;
            return Ok(Lx::Key(v));
        }
        if (c == b's' || c == b'l') && self.peek(2) == b'"' {
            self.i += 2;
            let h = self.quoted(b'"')?;
            let b = self.unhex(&h)?;
            return Ok(if c == b's' { Lx::Str(b) } else { Lx::LStr(b) });
        }
        if c == b'f' && self.peek(2) == b'0' && matches!(self.peek(3), b'x' | b'X') {
            let j = self.ident_at(self.i + 4);
            let v = u32::from_str_radix(std::str::from_utf8(&self.s[self.i + 4..j]).unwrap(), 16)
                .map_err(|_| self.err("bad #f0x float"))?;
            self.i = j;
            return Ok(Lx::Float(f32::from_bits(v)));
        }
        if c.is_ascii_alphabetic() {
            let j = self.ident_at(self.i + 1);
            let d = std::str::from_utf8(&self.s[self.i + 1..j])
                .unwrap()
                .to_ascii_lowercase();
            self.i = j;
            return Ok(Lx::Directive(d));
        }
        Err(self.err("unexpected '#'"))
    }

    fn next(&mut self) -> Result<Lx> {
        loop {
            let c = self.peek(0);
            match c {
                0 if self.i >= self.s.len() => return Ok(Lx::Eof),
                b' ' | b'\t' | b'\r' => self.i += 1,
                b'/' if self.peek(1) == b'/' => {
                    while self.i < self.s.len() && self.s[self.i] != b'\n' {
                        self.i += 1;
                    }
                }
                b';' => {
                    while self.i < self.s.len() && self.s[self.i] != b'\n' {
                        self.i += 1;
                    }
                }
                _ => break,
            }
        }
        let c = self.peek(0);
        if c == b'\n' {
            self.i += 1;
            self.line += 1;
            return Ok(Lx::Nl);
        }
        if c.is_ascii_digit() || (c == b'-' || c == b'.') && self.peek(1).is_ascii_digit() {
            if c == b'.' {
                // ".5" style float
                let start = self.i;
                self.i += 1;
                while self.peek(0).is_ascii_digit() {
                    self.i += 1;
                }
                let txt = std::str::from_utf8(&self.s[start..self.i]).unwrap();
                return txt
                    .parse::<f32>()
                    .map(Lx::Float)
                    .map_err(|_| self.err("bad float"));
            }
            return self.number();
        }
        if c.is_ascii_alphabetic() || c == b'_' {
            let j = self.ident_at(self.i);
            let id = std::str::from_utf8(&self.s[self.i..j]).unwrap().to_string();
            self.i = j;
            return Ok(Lx::Ident(id));
        }
        match c {
            b'"' => return self.quoted(b'"').map(Lx::Str),
            b'\'' => return self.quoted(b'\'').map(Lx::LStr),
            b'#' => return self.hash(),
            b'@' => {
                self.i += 1;
                if self.peek(0) == b'*' {
                    self.i += 1;
                    let start = self.i;
                    while self.peek(0).is_ascii_digit() {
                        self.i += 1;
                    }
                    let w = std::str::from_utf8(&self.s[start..self.i]).unwrap();
                    return w
                        .parse()
                        .map(Lx::At)
                        .map_err(|_| self.err("bad random weight"));
                }
                return Ok(Lx::At(1));
            }
            b'<' => {
                if let Some(a) = self.arg()? {
                    return Ok(a);
                }
            }
            _ => {}
        }
        for p in PUNCTS {
            if self.s[self.i..].starts_with(p.as_bytes()) {
                self.i += p.len();
                return Ok(Lx::Punct(p));
            }
        }
        Err(self.err(format!("unexpected character {:?}", c as char)))
    }
}

// ================================================================= parsing

struct Parser {
    toks: Vec<(Lx, usize)>,
    i: usize,
    /// Names of globals written as `name = #merge { ... }` or
    /// `name = #append [ ... ]` (patch files only).
    merges: Vec<u32>,
}

impl Parser {
    fn peek(&self) -> &Lx {
        &self.toks[self.i].0
    }
    fn peek_at(&self, k: usize) -> &Lx {
        self.toks.get(self.i + k).map_or(&Lx::Eof, |t| &t.0)
    }
    fn bump(&mut self) -> Lx {
        let t = self.toks[self.i].0.clone();
        if self.i + 1 < self.toks.len() {
            self.i += 1;
        }
        t
    }
    fn err(&self, m: impl std::fmt::Display) -> Error {
        Error::Format(format!("line {}: {m}", self.toks[self.i].1))
    }
    fn skip_nl(&mut self) {
        while *self.peek() == Lx::Nl {
            self.bump();
        }
    }
    fn expect_punct(&mut self, p: &str) -> Result<()> {
        self.skip_nl();
        match self.bump() {
            Lx::Punct(q) if q == p => Ok(()),
            t => Err(self.err(format!("expected '{p}', found {t:?}"))),
        }
    }

    fn name(&mut self) -> Result<u32> {
        self.skip_nl();
        match self.bump() {
            Lx::Ident(s) => Ok(qbkey(&s)),
            Lx::Key(k) => Ok(k),
            t => Err(self.err(format!("expected a name, found {t:?}"))),
        }
    }

    fn num(t: &Lx) -> Option<f32> {
        match *t {
            Lx::Float(f) => Some(f),
            Lx::Int(i) => Some(i as f32),
            _ => None,
        }
    }

    /// `(a, b)` / `(a, b, c)` numeric literal at the cursor, if any.
    fn pair_or_vector(&mut self) -> Option<Value> {
        if *self.peek() != Lx::Punct("(") {
            return None;
        }
        let a = Self::num(self.peek_at(1))?;
        if *self.peek_at(2) != Lx::Punct(",") {
            return None;
        }
        let b = Self::num(self.peek_at(3))?;
        match self.peek_at(4) {
            Lx::Punct(")") => {
                self.i += 5;
                Some(Value::Pair(a, b))
            }
            Lx::Punct(",") => {
                let c = Self::num(self.peek_at(5))?;
                if *self.peek_at(6) != Lx::Punct(")") {
                    return None;
                }
                self.i += 7;
                Some(Value::Vector(a, b, c))
            }
            _ => None,
        }
    }

    fn int(&self, v: i64) -> Result<i32> {
        if (i32::MIN as i64..=u32::MAX as i64).contains(&v) {
            Ok(v as i32)
        } else {
            Err(self.err("integer out of range"))
        }
    }

    fn value(&mut self) -> Result<Value> {
        self.skip_nl();
        if let Some(v) = self.pair_or_vector() {
            return Ok(v);
        }
        Ok(match self.bump() {
            Lx::Int(v) => Value::Int(self.int(v)?),
            Lx::Hex(v) => Value::Int(v as i32),
            Lx::Float(f) => Value::Float(f),
            Lx::Str(s) => Value::String(s),
            Lx::LStr(s) => Value::LocalString(s),
            Lx::Ident(s) => Value::Checksum(qbkey(&s)),
            Lx::Key(k) => Value::Checksum(k),
            Lx::Punct("{") => Value::Struct(self.struct_body()?),
            Lx::Punct("[") => Value::Array(self.array_body()?),
            Lx::Directive(d) if d == "rawscript" => {
                self.skip_nl();
                match self.bump() {
                    Lx::Str(h) => Value::RawScript(
                        Lexer {
                            s: b"",
                            i: 0,
                            line: 0,
                        }
                        .unhex(&h)?,
                    ),
                    _ => return Err(self.err("expected hex string after #rawscript")),
                }
            }
            t => return Err(self.err(format!("expected a value, found {t:?}"))),
        })
    }

    /// Items up to the closing `}` (already past the opening brace).
    fn struct_body(&mut self) -> Result<Struct> {
        let mut s = Struct::default();
        loop {
            self.skip_nl();
            if *self.peek() == Lx::Punct("}") {
                self.bump();
                return Ok(s);
            }
            let named = matches!(self.peek(), Lx::Ident(_) | Lx::Key(_))
                && *self.peek_at(1) == Lx::Punct("=");
            if named {
                let k = self.name()?;
                self.expect_punct("=")?;
                let v = self.value()?;
                s.items.push((k, v));
            } else {
                if *self.peek() == Lx::Eof {
                    return Err(self.err("unterminated struct"));
                }
                let v = self.value()?;
                s.items.push((0, v));
            }
        }
    }

    fn array_body(&mut self) -> Result<Array> {
        let mut items = Vec::new();
        loop {
            self.skip_nl();
            if *self.peek() == Lx::Punct("]") {
                self.bump();
                break;
            }
            if *self.peek() == Lx::Eof {
                return Err(self.err("unterminated array"));
            }
            items.push(self.value()?);
        }
        let elem_type = items.first().map_or(ty::NONE, Value::type_id);
        if items.iter().any(|v| v.type_id() != elem_type) {
            return Err(self.err("array elements must all have the same type"));
        }
        Ok(Array { elem_type, items })
    }

    /// Script tokens up to (not including) `endscript`, or for a random
    /// branch up to the `@`/`)` that ends it.
    fn script_seq(&mut self, out: &mut Vec<Tok>, in_random: bool) -> Result<()> {
        let mut parens = 0;
        loop {
            if in_random && parens == 0 && matches!(self.peek(), Lx::At(_) | Lx::Punct(")")) {
                return Ok(());
            }
            if let Some(v) = self.pair_or_vector() {
                out.push(match v {
                    Value::Pair(a, b) => Tok::Pair([a, b]),
                    Value::Vector(a, b, c) => Tok::Vector([a, b, c]),
                    _ => unreachable!(),
                });
                continue;
            }
            let t = self.bump();
            let tok = match t {
                Lx::Eof => return Err(self.err("missing endscript")),
                Lx::Nl => Tok::Newline,
                Lx::Ident(s) => {
                    let l = s.to_ascii_lowercase();
                    if l == "endscript" {
                        if in_random {
                            return Err(self.err("endscript inside random(...)"));
                        }
                        self.i -= 1;
                        return Ok(());
                    }
                    if let Some((k, _)) = script::RANDOM_KINDS.iter().find(|(_, n)| *n == l) {
                        self.random(out, *k)?;
                        continue;
                    }
                    match script::SIMPLE.iter().find(|(_, n)| *n == l) {
                        Some((o, _)) => Tok::Op(*o),
                        None => Tok::Name(qbkey(&s)),
                    }
                }
                Lx::Key(k) => Tok::Name(k),
                Lx::Arg(k) => Tok::Arg(k),
                Lx::AllArgs => Tok::Op(op::ALL_ARGS),
                Lx::Int(v) => Tok::Int(self.int(v)?),
                Lx::Hex(v) => Tok::HexInt(v),
                Lx::Float(f) => Tok::Float(f),
                Lx::Str(s) => Tok::String(s),
                Lx::LStr(s) => Tok::LocalString(s),
                Lx::HashBrace => Tok::InlineStruct(self.struct_body()?),
                Lx::Punct(p) => {
                    if p == "(" {
                        parens += 1;
                    } else if p == ")" {
                        parens -= 1;
                    }
                    let (o, _) = script::SIMPLE.iter().find(|(_, n)| *n == p).unwrap();
                    Tok::Op(*o)
                }
                t => return Err(self.err(format!("unexpected {t:?} in script"))),
            };
            out.push(tok);
        }
    }

    fn random(&mut self, out: &mut Vec<Tok>, kind: u8) -> Result<()> {
        match self.bump() {
            Lx::Punct("(") => {}
            t => return Err(self.err(format!("expected '(' after random, found {t:?}"))),
        }
        let mut weights = Vec::new();
        let mut branches = Vec::new();
        // Newlines before the first '@' sit between the header and branch 0.
        let mut pre = 0;
        loop {
            match self.bump() {
                Lx::At(w) => {
                    let mut b = Vec::new();
                    self.script_seq(&mut b, true)?;
                    weights.push(w);
                    branches.push(b);
                }
                Lx::Punct(")") => break,
                Lx::Nl if weights.is_empty() => pre += 1,
                t => return Err(self.err(format!("expected '@' or ')' in random, found {t:?}"))),
            }
        }
        if weights.is_empty() {
            return Err(self.err("random(...) needs at least one '@' branch"));
        }
        out.push(Tok::Random(kind, weights));
        out.extend(std::iter::repeat_n(Tok::Newline, pre));
        for b in branches {
            out.push(Tok::RandomBranch);
            out.extend(b);
        }
        out.push(Tok::RandomEnd);
        Ok(())
    }

    fn file(&mut self) -> Result<QbFile> {
        let mut q = QbFile::default();
        let mut file_id = 0;
        loop {
            self.skip_nl();
            match self.peek().clone() {
                Lx::Eof => return Ok(q),
                Lx::Directive(d) if d == "fileid" => {
                    self.bump();
                    file_id = self.name()?;
                }
                Lx::Ident(s) if s.eq_ignore_ascii_case("script") => {
                    self.bump();
                    let name = self.name()?;
                    let mut crc = None;
                    let mut raw = false;
                    while let Lx::Directive(d) = self.peek().clone() {
                        self.bump();
                        match d.as_str() {
                            "crc" => match self.bump() {
                                Lx::Hex(v) => crc = Some(v),
                                _ => return Err(self.err("expected 0x... after #crc")),
                            },
                            "raw" => raw = true,
                            _ => return Err(self.err(format!("unknown script directive #{d}"))),
                        }
                    }
                    let body = if raw {
                        let mut body = Vec::new();
                        loop {
                            self.skip_nl();
                            match self.bump() {
                                Lx::Str(h) => body.extend(
                                    Lexer {
                                        s: b"",
                                        i: 0,
                                        line: 0,
                                    }
                                    .unhex(&h)?,
                                ),
                                Lx::Ident(s) if s.eq_ignore_ascii_case("endscript") => break,
                                t => {
                                    return Err(self.err(format!(
                                        "expected hex string in #raw script, found {t:?}"
                                    )))
                                }
                            }
                        }
                        body
                    } else {
                        let mut toks = Vec::new();
                        self.script_seq(&mut toks, false)?;
                        self.bump(); // endscript
                        script::encode(&toks).map_err(|e| self.err(e))?
                    };
                    let crc = match crc {
                        Some(c) => c,
                        None => script::crc(&body).map_err(|e| self.err(e))?,
                    };
                    q.items.push(Item {
                        name,
                        file_id,
                        value: Value::Script(Script::new(crc, body)),
                    });
                }
                Lx::Ident(_) | Lx::Key(_) => {
                    let name = self.name()?;
                    self.expect_punct("=")?;
                    let mode = match self.peek() {
                        Lx::Directive(d) if d == "merge" || d == "append" => Some(d.clone()),
                        _ => None,
                    };
                    if mode.is_some() {
                        self.bump();
                        self.merges.push(name);
                    }
                    let value = self.value()?;
                    match (mode.as_deref(), &value) {
                        (None, _)
                        | (Some("merge"), Value::Struct(_))
                        | (Some("append"), Value::Array(_)) => {}
                        (Some("merge"), _) => return Err(self.err("#merge needs a { struct }")),
                        _ => return Err(self.err("#append needs an [ array ]")),
                    }
                    q.items.push(Item {
                        name,
                        file_id,
                        value,
                    });
                }
                t => return Err(self.err(format!("expected a definition, found {t:?}"))),
            }
        }
    }
}

/// Compile QScript text into a QB file.
pub fn compile(src: &str) -> Result<QbFile> {
    let (q, merges) = compile_patch(src)?;
    if !merges.is_empty() {
        return Err(Error::Format(
            "#merge and #append are only allowed in mod patch files".into(),
        ));
    }
    Ok(q)
}

/// Read a `.q` file: UTF-8, or Latin-1 like the game's own text.
pub fn read_source(path: &std::path::Path) -> Result<String> {
    let src = std::fs::read(path).map_err(|e| Error::Format(format!("{}: {e}", path.display())))?;
    Ok(
        String::from_utf8(src)
            .unwrap_or_else(|e| e.as_bytes().iter().map(|&b| b as char).collect()),
    )
}

/// Compile a mod patch file. Also returns the globals marked `#merge` or
/// `#append`, which add to the existing struct or array instead of
/// replacing it.
pub fn compile_patch(src: &str) -> Result<(QbFile, Vec<u32>)> {
    let mut lx = Lexer {
        s: src.as_bytes(),
        i: 0,
        line: 1,
    };
    let mut toks = Vec::new();
    loop {
        let line = lx.line;
        let t = lx.next()?;
        let eof = t == Lx::Eof;
        toks.push((t, line));
        if eof {
            break;
        }
    }
    let mut p = Parser {
        toks,
        i: 0,
        merges: Vec::new(),
    };
    let q = p.file()?;
    Ok((q, p.merges))
}

/// Decompile a QB file to text.
pub fn decompile(q: &QbFile, syms: &Symbols) -> String {
    Decompiler::new(syms).decompile(q)
}
