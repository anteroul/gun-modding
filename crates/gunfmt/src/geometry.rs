//! Scenery for custom missions: turns a Wavefront `.obj` into the `.geom`
//! (what is drawn) and `.col` (what is solid) of a mission archive. Both are
//! documented in `docs/formats.md`.
//!
//! Coordinates are the game's own. Each `o` is an object, named like its
//! `levelgeometry` node. `usemtl 0x2f61508a` draws faces with that texture of
//! the archive. `usemtl collision` faces are solid and not drawn; an object
//! without any is solid where it is drawn. The game doesn't light scenery: that
//! is up to the colors after a corner's position (`v x y z r g b`, 0 to 1).

use crate::checksum::qbkey;
use crate::{Error, Result};

type V3 = [f32; 3];

#[derive(Debug, Clone, Copy, PartialEq)]
struct Corner {
    pos: V3,
    uv: [f32; 2],
    color: V3,
}
type Triangle = [Corner; 3];

#[derive(Debug, Default, PartialEq)]
struct Object {
    name: String,
    texture: Option<u32>,
    drawn: Vec<Triangle>,
    solid: Vec<Triangle>,
}

#[derive(Debug, PartialEq)]
pub struct Geometry {
    objects: Vec<Object>,
}

fn sub(a: V3, b: V3) -> V3 {
    std::array::from_fn(|i| a[i] - b[i])
}

/// Faces are counter-clockwise seen from the front.
fn normal(t: &Triangle) -> V3 {
    let (a, b) = (sub(t[1].pos, t[0].pos), sub(t[2].pos, t[0].pos));
    let n = [
        a[1] * b[2] - a[2] * b[1],
        a[2] * b[0] - a[0] * b[2],
        a[0] * b[1] - a[1] * b[0],
    ];
    let len = n.iter().map(|x| x * x).sum::<f32>().sqrt();
    if len > 0.0 {
        n.map(|x| x / len)
    } else {
        [0.0, 1.0, 0.0]
    }
}

fn bounds(points: impl Iterator<Item = V3>) -> (V3, V3) {
    points.fold(([f32::MAX; 3], [f32::MIN; 3]), |(lo, hi), p| {
        (
            std::array::from_fn(|i| lo[i].min(p[i])),
            std::array::from_fn(|i| hi[i].max(p[i])),
        )
    })
}

fn corners(t: &[Triangle]) -> impl Iterator<Item = V3> + '_ {
    t.iter().flatten().map(|c| c.pos)
}

#[derive(Default)]
struct Out(Vec<u8>);

impl Out {
    fn u32s(&mut self, v: &[u32]) {
        self.0.extend(v.iter().flat_map(|x| x.to_le_bytes()));
    }
    fn u16s(&mut self, v: &[u16]) {
        self.0.extend(v.iter().flat_map(|x| x.to_le_bytes()));
    }
    fn f32s(&mut self, v: &[f32]) {
        self.0.extend(v.iter().flat_map(|x| x.to_le_bytes()));
    }
    fn align(&mut self) {
        self.0.resize(self.0.len().next_multiple_of(4), 0);
    }
    fn set(&mut self, at: usize, v: u32) {
        self.0[at..at + 4].copy_from_slice(&v.to_le_bytes());
    }
}

const NONE: u32 = u32::MAX;

impl Geometry {
    pub fn parse(text: &str) -> Result<Geometry> {
        let (mut pos, mut uv) = (Vec::<(V3, V3)>::new(), Vec::<[f32; 2]>::new());
        let mut objects: Vec<Object> = Vec::new();
        let mut material = "";
        for (n, line) in text.lines().enumerate() {
            let bad = |why: &str| Error::Format(format!("geometry.obj line {}: {why}", n + 1));
            let words: Vec<&str> = line.split_whitespace().collect();
            let Some((&key, args)) = words.split_first() else {
                continue;
            };
            let floats = |want: usize| -> Result<Vec<f32>> {
                args.iter()
                    .take(want)
                    .map(|w| w.parse().ok().filter(|x: &f32| x.is_finite()))
                    .collect::<Option<Vec<f32>>>()
                    .filter(|v| v.len() == want)
                    .ok_or_else(|| bad("expected numbers"))
            };
            match key {
                "v" if args.len() >= 6 => {
                    let v = floats(6)?;
                    pos.push(([v[0], v[1], v[2]], [v[3], v[4], v[5]]));
                }
                "v" => pos.push((floats(3)?.try_into().unwrap(), [1.0; 3])),
                "vt" => uv.push(floats(2)?.try_into().unwrap()),
                "o" => {
                    let name = args.first().ok_or_else(|| bad("an object needs a name"))?;
                    objects.push(Object {
                        name: name.to_string(),
                        ..Default::default()
                    });
                    material = "";
                }
                "usemtl" => material = args.first().copied().unwrap_or(""),
                "f" => {
                    let o = objects
                        .last_mut()
                        .ok_or_else(|| bad("a face before the first object"))?;
                    let pick = |w: &str| -> Option<Corner> {
                        let mut ix = w.split('/').map(|i| i.parse::<usize>().ok());
                        let p = ix.next()??.checked_sub(1)?;
                        let t = ix.next().flatten().and_then(|i| i.checked_sub(1));
                        let &(pos, color) = pos.get(p)?;
                        Some(Corner {
                            pos,
                            color,
                            uv: t.map_or(Some([0.0; 2]), |t| uv.get(t).copied())?,
                        })
                    };
                    let c = args
                        .iter()
                        .map(|w| pick(w))
                        .collect::<Option<Vec<Corner>>>()
                        .filter(|c| c.len() >= 3)
                        .ok_or_else(|| bad("bad face"))?;
                    let tris = (2..c.len()).map(|i| [c[0], c[i - 1], c[i]]);
                    if material == "collision" {
                        o.solid.extend(tris);
                        continue;
                    }
                    let tex = material
                        .strip_prefix("0x")
                        .and_then(|x| u32::from_str_radix(x, 16).ok())
                        .ok_or_else(|| {
                            bad("usemtl must be collision or a texture, e.g. 0x2f61508a")
                        })?;
                    if o.texture.is_some_and(|t| t != tex) {
                        return Err(bad("an object can only have one texture"));
                    }
                    o.texture = Some(tex);
                    o.drawn.extend(tris);
                }
                _ => {}
            }
        }
        for o in &mut objects {
            if o.solid.is_empty() {
                o.solid = o.drawn.clone();
            }
            let bad = |why: &str| Err(Error::Format(format!("geometry.obj: {} {why}", o.name)));
            if o.solid.is_empty() {
                return bad("has no faces");
            }
            if welded(&o.solid).0.len() > 255 {
                return bad("has over 255 solid corners; split it or add collision faces");
            }
            if o.drawn.len() * 3 > 0xffff {
                return bad("has too many faces; split it");
            }
            let (lo, hi) = bounds(corners(&o.solid));
            if (0..3).any(|i| hi[i] - lo[i] > 4000.0) {
                return bad("is over 4000 units long; split it");
            }
        }
        if objects.iter().all(|o| o.drawn.is_empty()) {
            return Err(Error::Format("geometry.obj draws nothing".into()));
        }
        Ok(Geometry { objects })
    }

    /// The scene. The offsets in it count from 8 bytes past its start.
    pub fn build_geom(&self) -> Vec<u8> {
        let drawn: Vec<&Object> = self
            .objects
            .iter()
            .filter(|o| !o.drawn.is_empty())
            .collect();
        let mut textures: Vec<u32> = drawn.iter().filter_map(|o| o.texture).collect();
        textures.sort();
        textures.dedup();
        // The name of a material can be anything unique.
        let material = |tex: u32| tex ^ 0x4d4f_4400;

        let mut f = Out::default();
        f.u32s(&[0]);
        f.u32s(&[0xcaba_aafa; 7]);
        let scene_at = 0x10 + textures.len() * 0x120;
        f.u32s(&[
            0x1002 | (textures.len() as u32) << 16,
            scene_at as u32,
            0x10,
            NONE,
        ]);
        for &t in &textures {
            let mut m = Out(vec![0; 0x120]);
            for (at, v) in [
                (0x00, material(t)),
                (0x04, material(t)),
                (0x08, 1), // passes
                (0x10, 0x0001_0001),
                (0x30, 0x1024), // flags of the pass
                (0x40, t),
                (0xd0, 0x0001_0005),
                (0x104, NONE),
                (0x108, NONE),
                (0x10c, NONE),
            ] {
                m.set(at, v);
            }
            for at in [0x50, 0x54, 0x58] {
                m.set(at, 0.5f32.to_bits());
            }
            for at in [0xb0, 0xb4] {
                m.set(at, 3f32.to_bits());
            }
            for at in [0xe0, 0xe4, 0xe8, 0xec] {
                m.set(at, NONE);
            }
            f.0.extend(m.0);
        }

        let n = drawn.len();
        let sectors = 0xa4;
        let boxes = sectors + n * 0x30;
        let links = boxes + n * 0x68;
        let meshes = links + n * 0x14;
        let mut s = Out(vec![0; 8 + sectors]);
        let (lo, hi) = bounds(drawn.iter().flat_map(|o| corners(&o.drawn)));
        for (at, v) in [
            (0x00, 0xbabe_face),
            (0x08, 0x00a4_0002),
            (0x20, NONE),
            (0x24, NONE),
            (0x34, NONE),
            (0x38, NONE),
            (0x54, 1f32.to_bits()),
            (0x64, 1f32.to_bits()),
            (0x78, NONE),
            (0x84, n as u32),
            (0x88, sectors as u32),
            (0x8c, boxes as u32),
            (0x90, NONE),
            (0x94, links as u32),
            (0x98, meshes as u32),
            (0xa4, 0xa1),
            (0xa8, 0xa2),
        ] {
            s.set(at, v);
        }
        for i in 0..3 {
            s.set(0x48 + i * 4, lo[i].to_bits());
            s.set(0x58 + i * 4, hi[i].to_bits());
        }
        for o in &drawn {
            s.u32s(&[0, qbkey(&o.name), 0x8000_0007]);
            s.u32s(&[0; 9]);
        }
        for o in &drawn {
            let (lo, hi) = bounds(corners(&o.drawn));
            s.u32s(&[0x90, 0, 0, 0, 0, 0]);
            s.f32s(&[lo[0], lo[1], lo[2], 0.0, hi[0], hi[1], hi[2], 0.0]);
            s.u32s(&[0, 0, 0, 1]); // one mesh
            s.u32s(&[0; 8]);
        }
        s.0.resize(8 + meshes, 0);

        let mut data = 8 + meshes + n * 0xb0;
        let mut buffers = Out::default();
        for (i, o) in drawn.iter().enumerate() {
            let vertices = o.drawn.len() * 3;
            // A list of triangles as one strip; repeats join them.
            let mut strip: Vec<u16> = Vec::new();
            for t in 0..o.drawn.len() as u16 {
                let [a, b, c] = [t * 3, t * 3 + 1, t * 3 + 2];
                // Every triangle starts at an even position.
                if let Some(&last) = strip.last() {
                    strip.extend([last, last, a]);
                }
                strip.extend([a, b, c]);
            }
            let vertex_at = data - 8;
            let index_at = vertex_at + 12 + vertices * 40;
            let (lo, hi) = bounds(corners(&o.drawn));
            let center: V3 = std::array::from_fn(|i| (lo[i] + hi[i]) / 2.0);
            let radius = sub(hi, center).iter().map(|x| x * x).sum::<f32>().sqrt();
            let mut m = Out(vec![0; 0xb0]);
            let id = 0x0b + i as u32 * 0x1d;
            for (at, v) in [
                (0x00, if i == 0 { 0x40 } else { 0x2_0040 }),
                (0x04, center[0].to_bits()),
                (0x08, center[1].to_bits()),
                (0x0c, center[2].to_bits()),
                (0x10, radius.to_bits()),
                (0x14, material(o.texture.unwrap())),
                (0x18, 0xff01_0028), // 40 bytes per vertex
                (0x1c, 0x2000_0c1c),
                (0x20, 0x0006_01ff),
                (0x24, (vertices as u32) << 16 | 6),
                (0x28, strip.len() as u32),
                (0x38, strip.len() as u32),
                (0x3c, 0x18),
                (0x40, id),
                (0x44, 0x152),
                (0x50, NONE),
                (0x54, NONE),
                (0x58, 6),
                (0x5c, index_at as u32),
                (0x7c, vertex_at as u32),
                (0x88, vertices as u32 * 40),
                (0x94, id + 0x0e),
                (0xa8, NONE),
            ] {
                m.set(at, v);
            }
            for at in (0x60..0x7c).step_by(4).chain([0x80, 0x84]) {
                m.set(at, NONE);
            }
            s.0.extend(m.0);

            let from = buffers.0.len();
            buffers.u32s(&[0x0012_0045, 0, 0]);
            for t in &o.drawn {
                let n = normal(t);
                for c in t {
                    buffers.f32s(&c.pos);
                    buffers.f32s(&n);
                    buffers.u32s(&[pack_normal(n), pack_color(c.color)]);
                    buffers.f32s(&c.uv);
                }
            }
            buffers.u16s(&strip);
            buffers.align();
            data += buffers.0.len() - from;
        }
        s.0.extend(buffers.0);
        f.0.extend(s.0);
        f.0
    }

    pub fn build_col(&self) -> Vec<u8> {
        let parts: Vec<_> = self.objects.iter().map(|o| welded(&o.solid)).collect();
        let vertices: usize = parts.iter().map(|p| p.0.len()).sum();
        let faces: usize = parts.iter().map(|p| p.1.len()).sum();
        let mut f = Out::default();
        f.u32s(&[10, parts.len() as u32, vertices as u32, 0, faces as u32, 0]);
        f.u32s(&[vertices as u32, 0, 0, 0, 1, 1]);
        let (lo, hi) = bounds(self.objects.iter().flat_map(|o| corners(&o.solid)));
        f.f32s(&[lo[0], lo[1], lo[2], 1.0, hi[0], hi[1], hi[2], 1.0]);
        let (mut v0, mut f0) = (0u32, 0u32);
        for (i, (o, (v, t))) in self.objects.iter().zip(&parts).enumerate() {
            let (lo, hi) = bounds(v.iter().copied());
            f.u32s(&[qbkey(&o.name), (v.len() as u32) << 16]);
            // 0x0101: byte indices, and positions in sixteenths.
            f.u32s(&[0x0101_0000 | t.len() as u32, f0 * 8]);
            f.f32s(&[lo[0], lo[1], lo[2], 1.0, hi[0], hi[1], hi[2], 1.0]);
            f.u32s(&[v0 * 6, i as u32 * 8, v0, 1f32.to_bits()]);
            v0 += v.len() as u32;
            f0 += t.len() as u32;
        }
        for (v, _) in &parts {
            let (lo, _) = bounds(v.iter().copied());
            for p in v {
                f.u16s(&sub(*p, lo).map(|x| (x * 16.0).round() as u16));
            }
        }
        f.0.extend(std::iter::repeat_n(0x80, vertices));
        f.align();
        for (_, t) in &parts {
            for [a, b, c] in t {
                f.u32s(&[0]);
                f.0.extend([*a, *b, *c, 0xff]);
            }
        }
        // Every object gets a tree of one leaf that lists all its faces.
        f.u32s(&[parts.len() as u32 * 8]);
        let mut at = 0;
        for (_, t) in &parts {
            f.u32s(&[(t.len() as u32) << 16 | 3, at]);
            at += t.len() as u32;
        }
        for (_, t) in &parts {
            f.u16s(&(0..t.len() as u16).collect::<Vec<_>>());
        }
        f.0
    }
}

/// Takes away the invisible walls across the ends of a train car, given its
/// collision. The ones along the sides stay. Returns how many faces that was.
pub fn open_ends(d: &mut [u8]) -> Result<usize> {
    // Not drawn, and stops the hero.
    const WALL: u16 = 0x108c;
    let short = || Error::Format("this isn't the collision of a model".into());
    let u16_at = |d: &[u8], o: usize| {
        let b = d.get(o..o + 2).ok_or_else(short)?;
        Ok::<_, Error>(u16::from_le_bytes([b[0], b[1]]) as usize)
    };
    if d.len() < 0x90 || d[..8] != [10, 0, 0, 0, 1, 0, 0, 0] || d[0x5a..0x5c] != [0, 1] {
        return Err(short());
    }
    let (vertices, faces) = (u16_at(d, 0x56)?, u16_at(d, 0x58)?);
    let start = (0x90 + vertices * 7).next_multiple_of(4);
    let (mut ends, mut keep) = (Vec::new(), None);
    for f in 0..faces {
        let at = start + f * 10;
        if u16_at(d, at)? as u16 != WALL {
            continue;
        }
        // Across the car: all corners are as far along it.
        let mut along = [0; 3];
        for (i, y) in along.iter_mut().enumerate() {
            *y = u16_at(d, 0x90 + u16_at(d, at + 4 + i * 2)? * 6 + 2)?;
        }
        if along[0] == along[1] && along[1] == along[2] {
            ends.push(at);
        } else {
            keep = Some(at);
        }
    }
    // The tree refers to faces by number, so none can go: make them copies of a
    // side.
    if let Some(side) = keep {
        for at in &ends {
            d.copy_within(side..side + 10, *at);
        }
    } else {
        ends.clear();
    }
    Ok(ends.len())
}

/// Half is the texture's own brightness.
fn pack_color(c: V3) -> u32 {
    let [r, g, b] = c.map(|x| (x.clamp(0.0, 1.0) * 128.0) as u32);
    0x8000_0000 | r << 16 | g << 8 | b
}

/// Signed 11:11:10 bits.
fn pack_normal(n: V3) -> u32 {
    let q = |x: f32, max: f32, bits: u32| (x * max).round() as i32 as u32 & ((1 << bits) - 1);
    q(n[0], 1023.0, 11) | q(n[1], 1023.0, 11) << 11 | q(n[2], 511.0, 10) << 22
}

/// Shared corners, and triangles that index them.
fn welded(t: &[Triangle]) -> (Vec<V3>, Vec<[u8; 3]>) {
    let mut v: Vec<V3> = Vec::new();
    let ix = t
        .iter()
        .map(|t| {
            t.map(|c| {
                let i = v.iter().position(|p| *p == c.pos).unwrap_or_else(|| {
                    v.push(c.pos);
                    v.len() - 1
                });
                i as u8
            })
        })
        .collect();
    (v, ix)
}

#[cfg(test)]
mod tests {
    use super::*;

    const OBJ: &str = "v 0 0 0\nv 0 0 10\nv 10 0 10\nv 10 0 0\nvt 0 1\n\
        o m_x_a\nusemtl 0x2f61508a\nf 1/1 2/1 3/1 4/1\n\
        o m_x_b\nusemtl collision\nf 1 2 3\n";

    #[test]
    fn parses() {
        let g = Geometry::parse(OBJ).unwrap();
        assert_eq!(g.objects[0].texture, Some(0x2f61508a));
        assert_eq!((g.objects[0].drawn.len(), g.objects[0].solid.len()), (2, 2));
        assert_eq!((g.objects[1].drawn.len(), g.objects[1].solid.len()), (0, 1));
        assert_eq!(normal(&g.objects[0].drawn[0]), [0.0, 1.0, 0.0]);
        for bad in ["f 1 2 3", "o a", "o a\nusemtl wood\nf 1 2 3", "v 1 x 2"] {
            let text = format!("v 0 0 0\nv 0 0 1\nv 1 0 0\n{bad}");
            assert!(Geometry::parse(&text).is_err(), "{bad}");
        }
    }

    #[test]
    fn strip_draws_the_triangles() {
        let g = Geometry::parse(OBJ).unwrap();
        let d = g.build_geom();
        let u = |at: usize| u32::from_le_bytes(d[at..at + 4].try_into().unwrap()) as usize;
        let scene = 0x20 + u(0x24);
        assert_eq!(u(scene), 0xbabe_face);
        let mesh = scene + 8 + u(scene + 0x98);
        let at = scene + 8 + u(mesh + 0x5c);
        let strip: Vec<u16> = (0..u(mesh + 0x28))
            .map(|i| u16::from_le_bytes(d[at + i * 2..][..2].try_into().unwrap()))
            .collect();
        assert_eq!(crate::model::strip_to_list(&strip), [0, 1, 2, 3, 4, 5]);
        assert_eq!(d.len(), (at + strip.len() * 2).next_multiple_of(4));
    }

    #[test]
    fn colors() {
        let g = Geometry::parse(&OBJ.replacen("v 0 0 0", "v 0 0 0 1 0.5 0", 1)).unwrap();
        assert_eq!(pack_color(g.objects[0].drawn[0][0].color), 0x8080_4000);
        assert_eq!(pack_color(g.objects[0].drawn[0][1].color), 0x8080_8080);
    }

    #[test]
    fn collision() {
        let d = Geometry::parse(OBJ).unwrap().build_col();
        // Header, 2 objects, 7 corners (+ shade), 3 faces, 2 leaves.
        let want = 0x50 + 2 * 64 + (7 * 6 + 7usize).next_multiple_of(4) + 3 * 8 + 4 + 2 * 8 + 3 * 2;
        assert_eq!(d.len(), want);
    }

    #[test]
    fn ends_open() {
        let mut d = vec![0u8; 0x90];
        d[0] = 10;
        d[4] = 1;
        (d[0x56], d[0x58], d[0x5b]) = (4, 3, 1);
        for v in [[0u16, 0, 0], [9, 0, 0], [0, 0, 9], [0, 9, 0]] {
            d.extend(v.iter().flat_map(|x| x.to_le_bytes()));
        }
        d.extend([0x80; 4]);
        // A wall across the end, one along the side, and a drawn end.
        for f in [
            [0x108cu16, 0, 0, 1, 2],
            [0x108c, 0, 0, 2, 3],
            [0x9c, 29, 0, 1, 2],
        ] {
            d.extend(f.iter().flat_map(|x| x.to_le_bytes()));
        }
        let old = d.clone();
        assert_eq!(open_ends(&mut d).unwrap(), 1);
        let at = 0x90 + 28;
        assert_eq!(d[at..at + 10], old[at + 10..at + 20]);
        assert_eq!(d[at + 10..], old[at + 10..]);
        assert_eq!(open_ends(&mut d).unwrap(), 0);
        assert!(open_ends(&mut [0; 20]).is_err());
    }
}
