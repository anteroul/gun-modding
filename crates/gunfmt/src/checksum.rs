//! The Neversoft "QB key" checksum used for every name in the engine.
//!
//! It is a standard CRC-32 (reflected, polynomial 0xEDB88320) with an initial
//! value of 0xFFFFFFFF and *no* final XOR, computed over the lowercased name
//! with `/` normalised to `\`.

const fn make_table() -> [u32; 256] {
    let mut table = [0u32; 256];
    let mut i = 0;
    while i < 256 {
        let mut c = i as u32;
        let mut k = 0;
        while k < 8 {
            c = if c & 1 != 0 {
                0xEDB8_8320 ^ (c >> 1)
            } else {
                c >> 1
            };
            k += 1;
        }
        table[i] = c;
        i += 1;
    }
    table
}

static TABLE: [u32; 256] = make_table();

/// Raw CRC over bytes exactly as given (no case folding).
pub fn crc_raw(bytes: &[u8]) -> u32 {
    let mut crc = 0xFFFF_FFFFu32;
    for &b in bytes {
        crc = TABLE[((crc ^ b as u32) & 0xFF) as usize] ^ (crc >> 8);
    }
    crc
}

/// Checksum of a script name or path, as the engine computes it.
pub fn qbkey(name: &str) -> u32 {
    qbkey_append(0xFFFF_FFFF, name)
}

/// Checksum of a name plus `suffix`, from the checksum of the name.
pub fn qbkey_append(name: u32, suffix: &str) -> u32 {
    let mut crc = name;
    for &b in suffix.as_bytes() {
        let b = match b {
            b'/' => b'\\',
            b => b.to_ascii_lowercase(),
        };
        crc = TABLE[((crc ^ b as u32) & 0xFF) as usize] ^ (crc >> 8);
    }
    crc
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn known_vectors() {
        // Pairs taken from data/scripts/gun_params.dbg.
        assert_eq!(qbkey("forward"), 0x186e_d079);
        assert_eq!(qbkey("horse_control"), 0xafc8_402a);
        assert_eq!(qbkey("CONTROL_CONFIG_Invert_Horizontal"), 0x8eb5_002b);
        // PAK terminator and extension.
        assert_eq!(qbkey("last"), 0xb524_565f);
        assert_eq!(qbkey(".qb"), 0xa7f5_05c4);
        assert_eq!(qbkey("a/b"), qbkey("A\\B"));
        assert_eq!(
            qbkey_append(qbkey("m_x"), "_NodeArray"),
            qbkey("m_x_nodearray")
        );
    }
}
