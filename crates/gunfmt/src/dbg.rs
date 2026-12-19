//! `.dbg` symbol files and the merged checksum -> name table.
//!
//! The game ships one `.dbg` per compiled script (loose and inside
//! `data/pakhi/dbg.pak.xbx`):
//!
//! ```text
//! [LineNumbers]
//! ...
//! [Checksums]
//! 0x186ed079 forward
//! ```

use std::collections::HashMap;

use crate::checksum::qbkey;

#[derive(Debug, Default, Clone)]
pub struct Symbols {
    names: HashMap<u32, String>,
}

impl Symbols {
    pub fn new() -> Self {
        Self::default()
    }

    /// Add every `[Checksums]` pair from a `.dbg` file. Returns how many were new.
    pub fn add_dbg(&mut self, text: &str) -> usize {
        let mut in_checksums = false;
        let mut added = 0;
        for line in text.lines() {
            let line = line.trim();
            if line.starts_with('[') {
                in_checksums = line.eq_ignore_ascii_case("[Checksums]");
                continue;
            }
            if !in_checksums {
                continue;
            }
            let Some((hex, name)) = line.split_once(' ') else {
                continue;
            };
            let Some(hex) = hex.strip_prefix("0x") else {
                continue;
            };
            if let Ok(key) = u32::from_str_radix(hex, 16) {
                if self.insert(key, name) {
                    added += 1;
                }
            }
        }
        added
    }

    /// Insert a name, preferring the first spelling seen. Returns true if new.
    pub fn insert(&mut self, key: u32, name: &str) -> bool {
        if self.names.contains_key(&key) {
            return false;
        }
        self.names.insert(key, name.to_string());
        true
    }

    /// Insert a candidate name only if it hashes to its key.
    pub fn insert_name(&mut self, name: &str) -> bool {
        self.insert(qbkey(name), name)
    }

    pub fn get(&self, key: u32) -> Option<&str> {
        self.names.get(&key).map(String::as_str)
    }

    pub fn len(&self) -> usize {
        self.names.len()
    }

    pub fn is_empty(&self) -> bool {
        self.names.is_empty()
    }

    /// `0xXXXXXXXX\tname` lines, sorted by name.
    pub fn to_tsv(&self) -> String {
        let mut v: Vec<_> = self.names.iter().collect();
        v.sort_by(|a, b| {
            a.1.to_ascii_lowercase()
                .cmp(&b.1.to_ascii_lowercase())
                .then(a.0.cmp(b.0))
        });
        let mut s = String::new();
        for (k, n) in v {
            s.push_str(&format!("0x{k:08x}\t{n}\n"));
        }
        s
    }

    pub fn from_tsv(text: &str) -> Self {
        let mut s = Self::new();
        for line in text.lines() {
            if let Some((hex, name)) = line.split_once('\t') {
                if let Ok(k) = u32::from_str_radix(hex.trim_start_matches("0x"), 16) {
                    s.insert(k, name);
                }
            }
        }
        s
    }
}
