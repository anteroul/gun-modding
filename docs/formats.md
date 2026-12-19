# GUN file formats

Reverse-engineered from the Steam PC release of GUN (Neversoft, 2005; Steam
app 2610). All integers are little-endian. Every claim here is checked by the
test suite against the full game data (`cargo test --release -- --ignored`
with `GUN_DIR` set).

## Checksums (QB keys)

Every name in the engine (globals, script names, struct keys, file ids,
archive member names) is stored as a 32-bit checksum:

```
crc = 0xFFFFFFFF
for each byte b of name:
    b = lowercase(b); if b == '/' then b = '\'
    crc = table[(crc ^ b) & 0xFF] ^ (crc >> 8)     # standard CRC-32 table (0xEDB88320)
result = crc                                       # no final XOR
```

So `qbkey(x) == zlib.crc32(x.lower()) ^ 0xFFFFFFFF`. Examples:
`forward = 0x186ed079`, `.qb = 0xa7f505c4`, `last = 0xb524565f`.

## .dbg symbol files

Plain text, one per compiled script, both loose and inside
`data/pakhi/dbg.pak.xbx`:

```
[LineNumbers]
[Checksums]
0x186ed079 forward
```

Together they name about 101,000 checksums (`gun symbols`). Archive member
paths and `c:\gun\data\<path>.qb` file ids add the rest.

## PAK / PAB archives (`*.pak.xbx`, `*.pab.xbx`)

An entry table followed by file data. With a `.pab`, the `.pak` holds
everything before the first file's data and the `.pab` holds the rest.
Offsets are relative to the two files concatenated.

| offset | size | field |
|-------:|-----:|-------|
| 0x00 | 4 | type: `qbkey(extension)`, e.g. `.qb`, `.tex`, `.img`, `.ska`. `qbkey("last")` ends the table |
| 0x04 | 4 | data offset, relative to the start of **this entry** |
| 0x08 | 4 | data size (4 for the `last` entry) |
| 0x0C | 4 | usually `qbkey(relative path)` |
| 0x10 | 4 | often `qbkey(archive base name)`, else 0 |
| 0x14 | 4 | usually `qbkey("c:\gun\data\" + path)`, or 0 |
| 0x18 | 4 | unknown, mostly 0 |
| 0x1C | 4 | flags; `0x20` = a 160-byte NUL-padded path follows the entry |

Data starts at `align_up(table_end + 1, 0x80)`. Files are packed back to back
in table order, each aligned to 0x80 and zero padded. The `last` entry points
at a trailer: `AB AB AB AB`, 12 zero bytes, then `AB` to the 128-byte
boundary. A few archives have leftover garbage between the table and the
first file; the tools preserve it.

The checksum fields aren't fully understood, so `gun pak extract` saves them
verbatim in `pak.manifest`. `gun pak build` recomputes only offsets and
sizes. All 1086 archives rebuild byte-identically.

The 226 `sounds*/pak/*_sfx.pak.xbx` files share the extension but are a
different (audio bank) format.

## QB files (`*.qb.xbx`)

Compiled QScript. Header (28 bytes): `u32 0`, `u32 file size`, then the magic
`1c 08 02 04 10 04 08 0c 0c 08 02 04 14 02 04 0c 10 10 0c 00`.

### Value types

| id | type | stored |
|---:|------|--------|
| 0x01 | int | inline |
| 0x02 | float | inline |
| 0x03 | string | offset -> NUL-terminated, padded to 4 |
| 0x04 | local string | as string (`'...'` in source) |
| 0x05 | pair | offset -> `u32 0x100, f32, f32` |
| 0x06 | vector | offset -> `u32 0x100, f32, f32, f32` |
| 0x07 | script | offset -> script header |
| 0x0A | struct | offset -> struct |
| 0x0C | array | offset -> array |
| 0x0D | checksum | inline |

All data is laid out in order right after the item that points to it, so a
sequential writer reproduces the files exactly. Offsets are absolute in the
file (relative to the struct start for structs embedded in bytecode).

### Root items (20 bytes each, until EOF)

`u32 (type << 16) | 0x0400`, `u32 name`, `u32 file id`, `u32 value or offset`,
`u32 next (always 0)`. The file id is `qbkey("c:\gun\data\" + path)` with
`.xbx` removed, e.g. `c:\gun\data\scripts\gun_params.qb`.

### Struct

`u32 0x00010000`, `u32 offset of first item (0 = empty)`, then items:
`u32 (type << 9) | 0x100`, `u32 key (0 = unnamed value)`, `u32 value or
offset`, `u32 next item offset (0 = last)`.

One struct item in `cas_skater_m` holds an uncompressed, line-numbered script
of type 7, with its byte length in bits 16-23 of the type word.

### Array

`u32 (elem type << 16) | 0x100`, `u32 count`, `u32 slot`:
- count 0: the slot is 0 (header type 0).
- count 1: the slot holds the value inline (int/float/checksum) or points
  straight at the element.
- count > 1: the slot points at the raw values (int/float/checksum) or at a
  list of element offsets. In string arrays the strings are packed
  back to back, and only the last one is padded.

### Script

`u32 crc`, `u32 size`, `u32 compressed size`, body, padded to 4. The body is
stored raw when the compressed size equals the size.

**Compression** is Okumura's LZSS (`lzss.c`): 4096-byte ring buffer, matches
of 3-18 bytes, flag byte LSB-first (1 = literal), match = `off_lo,
(off_hi << 4) | (len - 3)`, ring buffer **initialised to spaces** and writing
from position 4078. With the binary-tree encoder all 16,410 shipped bodies
recompress byte-identically.

**CRC** is `qbkey`-style (no final XOR) over the body's bytes, skipping every
newline token (0x01) and the final `endscript` (0x24).

### Script bytecode

| op | token | operand |
|---:|-------|---------|
| 01 | newline | |
| 02 | newline with line number | u32 |
| 03 04 | `{` `}` | |
| 05 06 | `[` `]` | |
| 07 08 09 | `=` `.` `,` | |
| 0A 0B 0C 0D | `-` `+` `/` `*` | |
| 0E 0F | `(` `)` | |
| 11 12 13 14 15 | `==` `<` `<=` `>` `>=` | |
| 16 | name | u32 checksum |
| 17 | int | i32 |
| 18 | hex int | u32 |
| 1A | float | f32 |
| 1B / 1C | string / local string | u32 length incl. NUL, bytes, NUL |
| 1E / 1F | vector / pair | 3 / 2 f32 |
| 20 21 22 | `begin` `repeat` `break` | |
| 24 | `endscript` | |
| 28 29 | `endif` `return` | |
| 2C | `<...>` (all args) | |
| 2D | `<name>`: followed by a 16 name token | |
| 2E | jump | u32, from end of operand |
| 2F 40 41 | `random`, `randomnorepeat`, `randompermute` | u32 n, n x u16 weight, n x u32 branch offset (each from the end of its own field) |
| 30 | `randomrange` | |
| 32 33 39 | `\|\|` `&&` `not` | |
| 3C 3D 3E 3F | `switch` `endswitch` `case` `default` | |
| 42 | `:` | |
| 47 48 | `if` `else` | u16, from the operand to just past the matching `else`/`endif` |
| 49 | short jump | u16, from the operand |
| 4A | precompiled struct | u16 size, pad to 4 (relative to body start), struct with relative offsets |

The jumps are implied by structure, and the compiler regenerates them:

- **switch**: every `case`/`default` is followed by `49` skipping to the
  next label (or `endswitch`). Every label after the first is preceded by
  `49` jumping to just past `endswitch`.
- **random**: every branch but the last ends with `2E` jumping to the end of
  the block. Branches may be empty, and newlines may sit between the header
  and the first branch.

## Text syntax (gun-modding)

```
#fileid #"c:\gun\data\scripts\gun_params.qb"
walk_speed = 120
color = (1.0, 0.5, 0.0)
params = { name = "x"  flag  list = [ 1 2 3 ] }
script Enter_Thing
    if GotParam task_params
        <interest>=(<task_params>.interest)
    endif
    x = random(@ 1 @*3 2)
endscript
```

- Names: bare identifiers, `#"any text"`, or `#0x1234abcd` (unknown).
- Strings are raw Latin-1 with no escapes. `#s"hex"` / `#l"hex"` are the
  fallback for strings containing quotes or control characters.
- Floats always have a `.` or exponent; `#f0x...` gives exact bits.
- In scripts every newline is a token. `{ }` builds a struct from tokens and
  `#{ }` is a precompiled struct; the shipped scripts use both.
- `@*N` sets a random branch's weight.
- Comments: `//` or `;` to end of line.
- Mod patch files only: `name = #merge { ... }` updates fields of an
  existing struct instead of replacing it.
