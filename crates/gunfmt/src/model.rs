//! Character models: `.skin` meshes and `.stex` texture dictionaries.
//!
//! Both are documented in `docs/formats.md`. Vertices are stored in the bind
//! pose, so a model can be drawn without its skeleton.

use crate::{Error, Result};

const SKIN_FILL: u32 = 0xcaba_aafa;
const SCENE_MAGIC: u32 = 0xbabe_face;
const TEX_MAGIC: u32 = 0xface_caa2;
const MATERIAL_SIZE: usize = 0x120;
const MESH_SIZE: usize = 0xb0;
/// The models of the lower level of detail lack a field of each mesh, somewhere
/// before the offsets.
const MESH_SIZE_LO: usize = 0xac;

fn bytes<const N: usize>(d: &[u8], at: usize) -> Result<[u8; N]> {
    at.checked_add(N)
        .and_then(|end| d.get(at..end))
        .map(|s| s.try_into().unwrap())
        .ok_or(Error::Truncated(at))
}
fn u16_at(d: &[u8], at: usize) -> Result<u16> {
    Ok(u16::from_le_bytes(bytes(d, at)?))
}
fn u32_at(d: &[u8], at: usize) -> Result<u32> {
    Ok(u32::from_le_bytes(bytes(d, at)?))
}
fn f32_at(d: &[u8], at: usize) -> Result<f32> {
    Ok(f32::from_le_bytes(bytes(d, at)?))
}
fn size_at(d: &[u8], at: usize) -> Result<usize> {
    Ok(u32_at(d, at)? as usize)
}

#[derive(Debug, Clone, PartialEq)]
pub struct Material {
    pub name: u32,
    /// Checksum of the base texture. The game draws up to three more on top.
    pub texture: u32,
    /// Multiplies the texture; 1.0 leaves it unchanged.
    pub color: [f32; 3],
    /// Blended with what is behind it (hair, fringes).
    pub blend: bool,
}

#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Vertex {
    pub pos: [f32; 3],
    pub normal: [f32; 3],
    /// RGBA, 1.0 leaves the texture unchanged.
    pub color: [f32; 4],
    pub uv: [f32; 2],
}

#[derive(Debug, Clone, PartialEq)]
pub struct Mesh {
    /// Index into [`Skin::materials`].
    pub material: usize,
    pub vertices: Vec<Vertex>,
    /// Triangle list.
    pub indices: Vec<u32>,
}

#[derive(Debug, Clone, PartialEq)]
pub struct Skin {
    pub materials: Vec<Material>,
    pub meshes: Vec<Mesh>,
}

/// A normal packed as signed 11:11:10 bits.
fn unpack_normal(v: u32) -> [f32; 3] {
    let v = v as i32;
    [
        (v << 21 >> 21) as f32 / 1023.0,
        (v << 10 >> 21) as f32 / 1023.0,
        (v >> 22) as f32 / 511.0,
    ]
}

/// A strip becomes a list. Repeated indices only join strips together.
pub(crate) fn strip_to_list(strip: &[u16]) -> Vec<u32> {
    let mut out = Vec::with_capacity(strip.len() * 3);
    for (i, t) in strip.windows(3).enumerate() {
        let [a, b, c] = [t[0] as u32, t[1] as u32, t[2] as u32];
        if a != b && b != c && a != c {
            out.extend(if i % 2 == 0 { [a, b, c] } else { [b, a, c] });
        }
    }
    out
}

impl Skin {
    pub fn parse(d: &[u8]) -> Result<Skin> {
        if u32_at(d, 4)? != SKIN_FILL {
            return Err(Error::Format("not a .skin file".into()));
        }
        let mut materials = Vec::new();
        for i in 0..u16_at(d, 0x22)? as usize {
            let m = 0x30 + i * MATERIAL_SIZE;
            materials.push(Material {
                name: u32_at(d, m)?,
                texture: u32_at(d, m + 0x40)?,
                color: [
                    f32_at(d, m + 0x50)? * 2.0,
                    f32_at(d, m + 0x54)? * 2.0,
                    f32_at(d, m + 0x58)? * 2.0,
                ],
                blend: u32_at(d, m + 0x0c)? & 0x100 != 0,
            });
        }

        let scene = 0x20 + size_at(d, 0x24)?;
        if u32_at(d, scene)? != SCENE_MAGIC {
            return Err(Error::Format("no scene in .skin file".into()));
        }
        let mut meshes = Vec::new();
        for i in 0..size_at(d, scene + 0x128)? {
            let m = scene + 0x160 + i * MESH_SIZE;
            let name = u32_at(d, m + 0x14)?;
            let material = materials
                .iter()
                .position(|x| x.name == name)
                .ok_or_else(|| Error::Format(format!("mesh {i} has no material {name:#010x}")))?;
            let stride = u16_at(d, m + 0x18)? as usize;
            let vertex_count = u16_at(d, m + 0x26)? as usize;
            let index_count = size_at(d, m + 0x28)?;
            let index_at = scene + 0x10 + size_at(d, m + 0x5c)?;
            let vertex_at = scene + 0x1c + size_at(d, m + 0x7c)?;
            if stride < 44 {
                return Err(Error::Format(format!("mesh {i}: vertex size {stride}")));
            }

            let mut vertices = Vec::with_capacity(vertex_count);
            for v in (0..vertex_count).map(|v| vertex_at + v * stride) {
                let c: [u8; 4] = bytes(d, v + 32)?; // BGRA, 0x80 = 1.0
                let c = c.map(|x| x as f32 / 128.0);
                vertices.push(Vertex {
                    pos: [f32_at(d, v)?, f32_at(d, v + 4)?, f32_at(d, v + 8)?],
                    normal: unpack_normal(u32_at(d, v + 24)?),
                    color: [c[2], c[1], c[0], c[3]],
                    uv: [f32_at(d, v + 36)?, f32_at(d, v + 40)?],
                });
            }
            let strip = (0..index_count)
                .map(|n| u16_at(d, index_at + n * 2))
                .collect::<Result<Vec<u16>>>()?;
            if strip.iter().any(|&n| n as usize >= vertex_count) {
                return Err(Error::Format(format!("mesh {i}: index out of range")));
            }
            meshes.push(Mesh {
                material,
                vertices,
                indices: strip_to_list(&strip),
            });
        }
        Ok(Skin { materials, meshes })
    }
}

/// Make a `.skin` follow one bone, instead of the bones each vertex names. That
/// drops whatever its own skeleton could do, such as move the face.
pub fn tie_to_bone(d: &mut [u8], bone: u16) -> Result<()> {
    const BONES: usize = 16;
    for v in vertices(d)?.1 {
        bytes::<8>(d, v + BONES)?;
        // All of them, whatever their weights: the third one's isn't in the file.
        for k in 0..4 {
            let at = v + BONES + k * 2;
            d[at..at + 2].copy_from_slice(&bone.to_le_bytes());
        }
    }
    Ok(())
}

/// Move a `.skin` up by `by` units. Every character has bones of their own size, so
/// a head can sit too low, or its mouth above the bones of the jaw, on another's.
pub fn raise(d: &mut [u8], by: f32) -> Result<()> {
    let (meshes, vertices) = vertices(d)?;
    // The middle of a mesh is in its header, after a flag.
    let heights = meshes.into_iter().map(|m| m + 8);
    for at in heights.chain(vertices.into_iter().map(|v| v + 4)) {
        let y = f32_at(d, at)? + by;
        d[at..at + 4].copy_from_slice(&y.to_le_bytes());
    }
    Ok(())
}

/// Where each mesh with vertices, and each vertex, of a `.skin` starts.
fn vertices(d: &[u8]) -> Result<(Vec<usize>, Vec<usize>)> {
    if u32_at(d, 4)? != SKIN_FILL {
        return Err(Error::Format("not a .skin file".into()));
    }
    let scene = 0x20 + size_at(d, 0x24)?;
    let count = size_at(d, scene + 0x128)?;
    let first = scene + 0x160;
    // The field is unused in the higher level.
    let lo = count > 0 && u32_at(d, first + 0x78)? != u32::MAX;
    let (mesh_size, offset) = if lo {
        (MESH_SIZE_LO, 0x78)
    } else {
        (MESH_SIZE, 0x7c)
    };
    let (mut meshes, mut out) = (Vec::new(), Vec::new());
    for m in (0..count).map(|i| first + i * mesh_size) {
        if u32_at(d, m + offset)? == u32::MAX {
            continue; // no vertices
        }
        let (stride, count) = (u16_at(d, m + 0x18)? as usize, u16_at(d, m + 0x26)? as usize);
        let at = scene + 0x1c + size_at(d, m + offset)?;
        bytes::<4>(d, (at + stride * count).saturating_sub(4))?;
        meshes.push(m);
        out.extend((0..count).map(|v| at + v * stride));
    }
    Ok((meshes, out))
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Texture {
    pub name: u32,
    pub width: usize,
    pub height: usize,
    /// `width * height` RGBA pixels, top row first.
    pub rgba: Vec<u8>,
}

/// Add textures of the dictionary `from` to `to`. Those that `to` already has are
/// skipped. Only for compressed textures, which is nearly all of them.
pub fn add_textures(to: &[u8], from: &[u8], ids: &[u32]) -> Result<Vec<u8>> {
    const ENTRY: usize = 40;
    const HEADER: usize = 20;
    const ALIGN: usize = 128;
    let table = |d: &[u8]| -> Result<(usize, usize)> {
        if u32_at(d, 0)? != TEX_MAGIC {
            return Err(Error::Format("not a texture dictionary".into()));
        }
        Ok((size_at(d, 8)?, u16_at(d, 6)? as usize))
    };
    let (to_table, to_count) = table(to)?;
    let (from_table, from_count) = table(from)?;
    // The entry, its header, and the pixels, unless they stay where they are.
    type Item<'a> = ([u8; ENTRY], [u8; HEADER], Option<&'a [u8]>);
    let mut all: Vec<Item> = Vec::new();
    let mut have = Vec::new();
    for e in (0..to_count).map(|i| to_table + i * ENTRY) {
        let header = bytes(to, size_at(to, e + 24)?)?;
        have.push(u32_at(to, e + 4)?);
        all.push((bytes(to, e)?, header, None));
    }
    let entries: Vec<usize> = (0..from_count).map(|i| from_table + i * ENTRY).collect();
    let mut starts = vec![from.len()];
    for &e in &entries {
        starts.push(size_at(from, e + 36)?);
    }
    for &id in ids {
        if have.contains(&id) {
            continue;
        }
        let mut found = None;
        for &e in &entries {
            if u32_at(from, e + 4)? == id {
                found = Some(e);
            }
        }
        let e = found.ok_or_else(|| Error::Format(format!("no texture {id:#010x}")))?;
        if u32_at(from, e + 28)? != u32::MAX {
            return Err(Error::Format(format!("texture {id:#010x} has a palette")));
        }
        let start = size_at(from, e + 36)?;
        let end = starts.iter().copied().filter(|&s| s > start).min();
        let pixels = from.get(start..end.unwrap_or(start));
        let header = bytes(from, size_at(from, e + 24)?)?;
        have.push(id);
        all.push((
            bytes(from, e)?,
            header,
            Some(pixels.ok_or(Error::Truncated(start))?),
        ));
    }

    // Everything after the table moves down to make room for the longer one.
    let headers = to_table + all.len() * ENTRY;
    let end = headers + all.len() * HEADER;
    let mut old = to.len();
    for e in (0..to_count).map(|i| to_table + i * ENTRY) {
        for at in [28, 36] {
            if u32_at(to, e + at)? != u32::MAX {
                old = old.min(size_at(to, e + at)?);
            }
        }
    }
    let data = end.next_multiple_of(ALIGN);
    let mut out = to
        .get(..to_table)
        .ok_or(Error::Truncated(to_table))?
        .to_vec();
    out[6..8].copy_from_slice(&(all.len() as u16).to_le_bytes());
    out[12..16].copy_from_slice(&(end as u32).to_le_bytes());
    out.resize(data, 0);
    out.extend_from_slice(&to[old..]);
    for (i, (entry, header, pixels)) in all.iter().enumerate() {
        let (e, h) = (to_table + i * ENTRY, headers + i * HEADER);
        out[e..e + ENTRY].copy_from_slice(entry);
        out[h..h + HEADER].copy_from_slice(header);
        let mut put = |at: usize, v: usize| {
            out[e + at..e + at + 4].copy_from_slice(&(v as u32).to_le_bytes());
        };
        put(24, h);
        match pixels {
            None => {
                for at in [28, 36] {
                    if u32_at(entry, at)? != u32::MAX {
                        put(at, size_at(entry, at)? - old + data);
                    }
                }
            }
            Some(p) => {
                let at = out.len().next_multiple_of(ALIGN);
                out[e + 36..e + 40].copy_from_slice(&(at as u32).to_le_bytes());
                out.resize(at, 0);
                out.extend_from_slice(p);
            }
        }
    }
    Ok(out)
}

/// Decode the largest mip level of every texture in a dictionary.
pub fn parse_textures(d: &[u8]) -> Result<Vec<Texture>> {
    if u32_at(d, 0)? != TEX_MAGIC {
        return Err(Error::Format("not a texture dictionary".into()));
    }
    let table = size_at(d, 8)?;
    let mut out = Vec::new();
    for e in (0..u16_at(d, 6)? as usize).map(|i| table + i * 40) {
        let width = u16_at(d, e + 8)? as usize;
        let height = u16_at(d, e + 10)? as usize;
        let [_mips, bits, _, dxt]: [u8; 4] = bytes(d, e + 16)?;
        let data = d.get(size_at(d, e + 36)?..).ok_or(Error::Truncated(e))?;
        out.push(Texture {
            name: u32_at(d, e + 4)?,
            width,
            height,
            rgba: match (dxt, bits) {
                (0, 32) => unswizzle(&decode_bgra(data, width * height)?, width, height),
                (0, 8) => {
                    let palette = d
                        .get(size_at(d, e + 28)?..)
                        .ok_or(Error::Truncated(e))
                        .and_then(|p| decode_bgra(p, 256))?;
                    let pixels = data.get(..width * height).ok_or(Error::Truncated(e))?;
                    let rgba: Vec<u8> = pixels
                        .iter()
                        .flat_map(|&i| &palette[i as usize * 4..][..4])
                        .copied()
                        .collect();
                    unswizzle(&rgba, width, height)
                }
                _ => decode_dxt(data, width, height, dxt)?,
            },
        });
    }
    Ok(out)
}

fn decode_bgra(d: &[u8], pixels: usize) -> Result<Vec<u8>> {
    let d = d.get(..pixels * 4).ok_or(Error::Truncated(d.len()))?;
    Ok(d.as_chunks::<4>()
        .0
        .iter()
        .flat_map(|p| [p[2], p[1], p[0], p[3]])
        .collect())
}

/// Uncompressed textures are in the Xbox's order: the bits of x and y take
/// turns in a pixel's position, until the shorter side runs out.
fn unswizzle(rgba: &[u8], width: usize, height: usize) -> Vec<u8> {
    let mut out = vec![0; rgba.len()];
    for y in 0..height {
        for x in 0..width {
            let (mut from, mut shift, mut bit) = (0, 0, 1);
            while bit < width || bit < height {
                for (v, side) in [(x, width), (y, height)] {
                    if bit < side {
                        from |= usize::from(v & bit != 0) << shift;
                        shift += 1;
                    }
                }
                bit <<= 1;
            }
            // Only sizes that aren't a power of two could fall outside.
            if let Some(p) = rgba.get(from * 4..from * 4 + 4) {
                out[(y * width + x) * 4..][..4].copy_from_slice(p);
            }
        }
    }
    out
}

fn rgb565(c: u16) -> [u32; 3] {
    let (r, g, b) = (c as u32 >> 11, c as u32 >> 5 & 63, c as u32 & 31);
    [r << 3 | r >> 2, g << 2 | g >> 4, b << 3 | b >> 2]
}

fn decode_dxt(d: &[u8], width: usize, height: usize, dxt: u8) -> Result<Vec<u8>> {
    let block = match dxt {
        1 => 8,
        5 => 16,
        _ => return Err(Error::Format(format!("unknown texture format DXT{dxt}"))),
    };
    let mut out = vec![0; width * height * 4];
    let mut at = 0;
    for by in (0..height).step_by(4) {
        for bx in (0..width).step_by(4) {
            let mut alpha = [255u8; 8];
            let mut alpha_bits = 0u64;
            if dxt == 5 {
                let a: [u8; 8] = bytes(d, at)?;
                alpha_bits = u64::from_le_bytes(a) >> 16;
                let (a0, a1) = (a[0] as u32, a[1] as u32);
                alpha = std::array::from_fn(|i| {
                    let i = i as u32;
                    match i {
                        0 => a0 as u8,
                        1 => a1 as u8,
                        _ if a0 > a1 => (((8 - i) * a0 + (i - 1) * a1) / 7) as u8,
                        6 => 0,
                        7 => 255,
                        _ => (((6 - i) * a0 + (i - 1) * a1) / 5) as u8,
                    }
                });
            }
            let c = at + block - 8;
            let (c0, c1) = (u16_at(d, c)?, u16_at(d, c + 2)?);
            let bits = u32_at(d, c + 4)?;
            let (p, q) = (rgb565(c0), rgb565(c1));
            // DXT1 can have a see-through color; DXT5 never does.
            let clear = dxt == 1 && c0 <= c1;
            let mix = |a: u32, b: u32| std::array::from_fn(|i| (a * p[i] + b * q[i]) / (a + b));
            let colors: [[u32; 3]; 4] = if clear {
                [p, q, mix(1, 1), [0; 3]]
            } else {
                [p, q, mix(2, 1), mix(1, 2)]
            };
            for i in 0..16 {
                let (x, y) = (bx + i % 4, by + i / 4);
                if x >= width || y >= height {
                    continue;
                }
                let n = (bits >> (2 * i) & 3) as usize;
                let a = match dxt {
                    5 => alpha[(alpha_bits >> (3 * i) & 7) as usize],
                    _ if clear && n == 3 => 0,
                    _ => 255,
                };
                let [r, g, b] = colors[n].map(|v| v as u8);
                out[(y * width + x) * 4..][..4].copy_from_slice(&[r, g, b, a]);
            }
            at += block;
        }
    }
    Ok(out)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn strips() {
        // Two triangles, a join, and one more.
        assert_eq!(
            strip_to_list(&[0, 1, 2, 3, 3, 4, 4, 5, 6]),
            [0, 1, 2, 2, 1, 3, 4, 5, 6]
        );
    }

    /// A dictionary of 4x4 DXT1 textures, each filled with one byte.
    fn dictionary(textures: &[(u32, u8)]) -> Vec<u8> {
        let (table, n) = (32, textures.len());
        let data = (table + n * 60).next_multiple_of(128);
        let mut d = vec![0; data + n * 128];
        d[..4].copy_from_slice(&TEX_MAGIC.to_le_bytes());
        d[6..8].copy_from_slice(&(n as u16).to_le_bytes());
        d[8..12].copy_from_slice(&(table as u32).to_le_bytes());
        for (i, (id, fill)) in textures.iter().enumerate() {
            let e = table + i * 40;
            let at = data + i * 128;
            d[e + 4..e + 8].copy_from_slice(&id.to_le_bytes());
            d[e + 8..e + 12].copy_from_slice(&[4, 0, 4, 0]);
            d[e + 16..e + 20].copy_from_slice(&[1, 32, 0, 1]);
            d[e + 24..e + 28].copy_from_slice(&((table + n * 40 + i * 20) as u32).to_le_bytes());
            d[e + 28..e + 32].copy_from_slice(&u32::MAX.to_le_bytes());
            d[e + 36..e + 40].copy_from_slice(&(at as u32).to_le_bytes());
            d[at..at + 8].fill(*fill);
        }
        d
    }

    #[test]
    fn textures_are_added() {
        let to = dictionary(&[(1, 0x11), (2, 0x22)]);
        let from = dictionary(&[(3, 0x33), (4, 0x44), (2, 0x55)]);
        // It has 2 already.
        let out = add_textures(&to, &from, &[4, 2]).unwrap();
        let both = parse_textures(&out).unwrap();
        let (a, b) = (parse_textures(&to).unwrap(), parse_textures(&from).unwrap());
        assert_eq!(both, [a[0].clone(), a[1].clone(), b[1].clone()]);
        assert!(add_textures(&to, &from, &[5]).is_err());
    }

    #[test]
    fn tied_to_a_bone() {
        // One mesh with two vertices of 24 bytes, and one without any.
        let scene = 0x20;
        let vertex_at = scene + 0x160 + 2 * MESH_SIZE;
        let mut d = vec![0; vertex_at + 48];
        let mut put = |at: usize, b: &[u8]| d[at..at + b.len()].copy_from_slice(b);
        put(4, &SKIN_FILL.to_le_bytes());
        put(scene + 0x128, &2u32.to_le_bytes());
        let m = scene + 0x160;
        put(m + 0x18, &24u16.to_le_bytes());
        put(m + 0x26, &2u16.to_le_bytes());
        put(m + 0x78, &u32::MAX.to_le_bytes());
        put(m + 0x7c, &((vertex_at - scene - 0x1c) as u32).to_le_bytes());
        put(m + MESH_SIZE + 0x7c, &u32::MAX.to_le_bytes());
        put(vertex_at + 12, &[200, 55, 0, 0, 1, 0, 2, 0, 3, 0, 4, 0]);
        put(vertex_at + 24 + 12, &[255, 0, 0, 0, 5, 0, 6, 0, 7, 0, 8, 0]);
        tie_to_bone(&mut d, 0x160).unwrap();
        let bones = |v: usize| d[vertex_at + v * 24 + 16..][..8].to_vec();
        assert_eq!(bones(0), [0x60, 1].repeat(4));
        assert_eq!(bones(1), [0x60, 1].repeat(4));
        assert!(tie_to_bone(&mut [0; 64], 1).is_err());
    }

    #[test]
    fn raised() {
        // The low level has smaller mesh records, with the vertices elsewhere.
        for (size, offset) in [(MESH_SIZE, 0x7c), (MESH_SIZE_LO, 0x78)] {
            let scene = 0x20;
            let first = scene + 0x160;
            let vertex_at = first + 2 * size;
            let mut d = vec![0; vertex_at + 2 * 2 * 24];
            let mut put = |at: usize, b: &[u8]| d[at..at + b.len()].copy_from_slice(b);
            put(4, &SKIN_FILL.to_le_bytes());
            put(scene + 0x128, &2u32.to_le_bytes());
            for i in 0..2 {
                let (m, v) = (first + i * size, vertex_at + i * 48);
                put(m + 0x18, &24u16.to_le_bytes());
                put(m + 0x26, &2u16.to_le_bytes());
                put(m + 0x78, &u32::MAX.to_le_bytes());
                put(m + offset, &((v - scene - 0x1c) as u32).to_le_bytes());
                put(m + 8, &50f32.to_le_bytes());
                for at in [v, v + 24] {
                    put(at, &7f32.to_le_bytes());
                    put(at + 4, &60f32.to_le_bytes());
                }
            }
            raise(&mut d, 5.5).unwrap();
            for i in 0..2 {
                assert_eq!(f32_at(&d, first + i * size + 8).unwrap(), 55.5);
            }
            for v in 0..4 {
                assert_eq!(f32_at(&d, vertex_at + v * 24).unwrap(), 7.0);
                assert_eq!(f32_at(&d, vertex_at + v * 24 + 4).unwrap(), 65.5);
            }
        }
        assert!(raise(&mut [0; 64], 1.0).is_err());
    }

    #[test]
    fn normals() {
        assert_eq!(unpack_normal(1023), [1.0, 0.0, 0.0]);
        assert_eq!(
            unpack_normal((-1023i32 as u32 & 0x7ff) << 11),
            [0.0, -1.0, 0.0]
        );
        assert_eq!(unpack_normal(511 << 22), [0.0, 0.0, 1.0]);
    }

    #[test]
    fn swizzled() {
        let px: Vec<u8> = (0..8).flat_map(|i| [i; 4]).collect();
        let order: Vec<u8> = unswizzle(&px, 4, 2).chunks(4).map(|p| p[0]).collect();
        assert_eq!(order, [0, 1, 4, 5, 2, 3, 6, 7]);
    }

    #[test]
    fn dxt() {
        // Red and blue; the first four pixels use each of the four colors.
        let color = [0x00, 0xf8, 0x1f, 0x00, 0b1110_0100, 0, 0, 0];
        let p = decode_dxt(&color, 4, 4, 1).unwrap();
        assert_eq!(p[..8], [255, 0, 0, 255, 0, 0, 255, 255]);
        assert_eq!(p[8..16], [170, 0, 85, 255, 85, 0, 170, 255]);
        // Swapped, DXT1 has a see-through color.
        let swapped = [0x1f, 0x00, 0x00, 0xf8, 0b1110_0100, 0, 0, 0];
        assert_eq!(decode_dxt(&swapped, 4, 4, 1).unwrap()[12..16], [0; 4]);
        let mut five = vec![200, 100, 0b001_000, 0, 0, 0, 0, 0];
        five.extend(color);
        let p = decode_dxt(&five, 4, 4, 5).unwrap();
        assert_eq!((p[3], p[7]), (200, 100));
        assert!(decode_dxt(&five[..9], 4, 4, 5).is_err());
    }
}
