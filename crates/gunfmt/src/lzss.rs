//! LZSS as used for compiled script bodies: Haruhiko Okumura's classic
//! `lzss.c` (4096-byte ring buffer, max match 18, threshold 2, flag bits
//! LSB-first with 1 = literal, ring buffer initialised to spaces).

const N: usize = 4096;
const F: usize = 18;
const THRESHOLD: usize = 2;
const NIL: usize = N;

pub fn decompress(src: &[u8], out_len: usize) -> Vec<u8> {
    let mut win = [b' '; N];
    let mut r = N - F;
    let mut out = Vec::with_capacity(out_len);
    let mut flags: u32 = 0;
    let mut i = 0;
    while out.len() < out_len && i < src.len() {
        flags >>= 1;
        if flags & 0x100 == 0 {
            flags = src[i] as u32 | 0xFF00;
            i += 1;
        }
        if flags & 1 != 0 {
            let Some(&c) = src.get(i) else { break };
            i += 1;
            out.push(c);
            win[r] = c;
            r = (r + 1) & (N - 1);
        } else {
            if i + 1 >= src.len() {
                break;
            }
            let (a, b) = (src[i] as usize, src[i + 1] as usize);
            i += 2;
            let off = a | ((b & 0xF0) << 4);
            let len = (b & 0x0F) + THRESHOLD + 1;
            for k in 0..len {
                let c = win[(off + k) & (N - 1)];
                out.push(c);
                win[r] = c;
                r = (r + 1) & (N - 1);
            }
        }
    }
    out.truncate(out_len);
    out
}

/// Binary-tree match finder, a direct port of Okumura's encoder so the output
/// matches the original tool's byte-for-byte.
struct Tree {
    text: Vec<u8>,
    lson: Vec<usize>,
    rson: Vec<usize>,
    dad: Vec<usize>,
    match_pos: usize,
    match_len: usize,
}

impl Tree {
    fn new() -> Self {
        let mut rson = vec![NIL; N + 257];
        for r in rson.iter_mut().skip(N + 1) {
            *r = NIL;
        }
        Tree {
            text: vec![b' '; N + F - 1],
            lson: vec![NIL; N + 1],
            rson,
            dad: vec![NIL; N + 1],
            match_pos: 0,
            match_len: 0,
        }
    }

    fn insert(&mut self, r: usize) {
        let mut cmp: i32 = 1;
        let mut p = N + 1 + self.text[r] as usize;
        self.rson[r] = NIL;
        self.lson[r] = NIL;
        self.match_len = 0;
        loop {
            if cmp >= 0 {
                if self.rson[p] != NIL {
                    p = self.rson[p];
                } else {
                    self.rson[p] = r;
                    self.dad[r] = p;
                    return;
                }
            } else if self.lson[p] != NIL {
                p = self.lson[p];
            } else {
                self.lson[p] = r;
                self.dad[r] = p;
                return;
            }
            let mut i = 1;
            while i < F {
                cmp = self.text[r + i] as i32 - self.text[p + i] as i32;
                if cmp != 0 {
                    break;
                }
                i += 1;
            }
            if i > self.match_len {
                self.match_pos = p;
                self.match_len = i;
                if i >= F {
                    break;
                }
            }
        }
        self.dad[r] = self.dad[p];
        self.lson[r] = self.lson[p];
        self.rson[r] = self.rson[p];
        self.dad[self.lson[p]] = r;
        self.dad[self.rson[p]] = r;
        if self.rson[self.dad[p]] == p {
            self.rson[self.dad[p]] = r;
        } else {
            self.lson[self.dad[p]] = r;
        }
        self.dad[p] = NIL;
    }

    fn delete(&mut self, p: usize) {
        if self.dad[p] == NIL {
            return;
        }
        let q;
        if self.rson[p] == NIL {
            q = self.lson[p];
        } else if self.lson[p] == NIL {
            q = self.rson[p];
        } else {
            let mut qq = self.lson[p];
            if self.rson[qq] != NIL {
                loop {
                    qq = self.rson[qq];
                    if self.rson[qq] == NIL {
                        break;
                    }
                }
                self.rson[self.dad[qq]] = self.lson[qq];
                self.dad[self.lson[qq]] = self.dad[qq];
                self.lson[qq] = self.lson[p];
                self.dad[self.lson[p]] = qq;
            }
            self.rson[qq] = self.rson[p];
            self.dad[self.rson[p]] = qq;
            q = qq;
        }
        self.dad[q] = self.dad[p];
        if self.rson[self.dad[p]] == p {
            self.rson[self.dad[p]] = q;
        } else {
            self.lson[self.dad[p]] = q;
        }
        self.dad[p] = NIL;
    }
}

pub fn compress(src: &[u8]) -> Vec<u8> {
    let mut out = Vec::with_capacity(src.len() / 2 + 16);
    if src.is_empty() {
        return out;
    }
    let mut t = Tree::new();
    let mut code_buf = [0u8; 17];
    code_buf[0] = 0;
    let mut code_ptr = 1;
    let mut mask: u8 = 1;
    let mut s = 0usize;
    let mut r = N - F;
    let mut input = src.iter().copied();
    let mut len = 0;
    while len < F {
        match input.next() {
            Some(c) => {
                t.text[r + len] = c;
                len += 1;
            }
            None => break,
        }
    }
    for i in 1..=F {
        t.insert(r - i);
    }
    t.insert(r);
    loop {
        if t.match_len > len {
            t.match_len = len;
        }
        if t.match_len <= THRESHOLD {
            t.match_len = 1;
            code_buf[0] |= mask;
            code_buf[code_ptr] = t.text[r];
            code_ptr += 1;
        } else {
            code_buf[code_ptr] = t.match_pos as u8;
            code_buf[code_ptr + 1] =
                (((t.match_pos >> 4) & 0xF0) | (t.match_len - (THRESHOLD + 1))) as u8;
            code_ptr += 2;
        }
        mask = mask.wrapping_shl(1);
        if mask == 0 {
            out.extend_from_slice(&code_buf[..code_ptr]);
            code_buf[0] = 0;
            code_ptr = 1;
            mask = 1;
        }
        let last_match_length = t.match_len;
        let mut i = 0;
        while i < last_match_length {
            let Some(c) = input.next() else { break };
            t.delete(s);
            t.text[s] = c;
            if s < F - 1 {
                t.text[s + N] = c;
            }
            s = (s + 1) & (N - 1);
            r = (r + 1) & (N - 1);
            t.insert(r);
            i += 1;
        }
        while i < last_match_length {
            t.delete(s);
            s = (s + 1) & (N - 1);
            r = (r + 1) & (N - 1);
            len -= 1;
            if len > 0 {
                t.insert(r);
            }
            i += 1;
        }
        if len == 0 {
            break;
        }
    }
    if code_ptr > 1 {
        out.extend_from_slice(&code_buf[..code_ptr]);
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn roundtrip() {
        let data: Vec<u8> = (0..20000u32)
            .map(|i| ((i * 7) % 251) as u8 ^ (i / 300) as u8)
            .collect();
        let c = compress(&data);
        assert!(c.len() < data.len());
        assert_eq!(decompress(&c, data.len()), data);
        assert_eq!(decompress(&compress(b"a"), 1), b"a");
    }
}
