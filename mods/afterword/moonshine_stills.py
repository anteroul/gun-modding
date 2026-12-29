#!/usr/bin/env python3
"""Writes custom/m_moonshine/geometry.obj: the five stills with what stands around
them, the chair in the jail and the fuse in the mine.

Run it from anywhere after changing something here. The nodes in nodes.q have the
same names."""
import math
import os

# In m_s_re2's textures, from the settlers' wagons.
PLANKS, BOARDS, CRATE = "0x3f707d1f", "0x93e35832", "0x7ee2437f"
IRON, CANVAS, WHEEL, DARK = "0x71a3c569", "0xa9b12d85", "0x78652474", "0x083cebd8"
GREY, COPPER, SOOT = (0.5, 0.5, 0.5), (1.0, 0.62, 0.38), (0.3, 0.27, 0.25)
SAIL = (0.8, 0.76, 0.66)

# Where: x, the ground, z, and the way it faces.
STILLS = {
    1: (13630, 403, -19540, 0.0),
    2: (23170, -278, -15570, 0.6),
    3: (26620, -1452, -13690, 0.0),
    4: (32200, -1424, -18650, 2.6),
    5: (37930, -1808, -18840, 1.2),
}
TENTS = {
    2: (23330, -315, -15450, 0.4),
    4: (32330, -1418, -18520, 2.0),
    5: (38090, -1808, -18960, 0.8),
}
WAGONS = {
    2: (23080, -296, -15390, 0.9),
    4: (32060, -1429, -18480, 1.2),
    5: (37760, -1820, -19000, 1.8),
}
CHAIR = (6880, -155, -1450, math.pi)
FUSE = [(26590, -1478, -13290), (26640, -1471, -13430), (26580, -1460, -13550), (26620, -1449, -13680)]

out, nv = [], 0


class Place:
    """Corners in the space of a thing that stands at (x, y, z), turned by yaw."""

    def __init__(self, at):
        self.x, self.y, self.z, yaw = at
        self.s, self.c = math.sin(yaw), math.cos(yaw)

    def quad(self, corners, tint, light=1.0, uv=((0, 1), (1, 1), (1, 0), (0, 0)), both=False):
        """Four corners, counter-clockwise from the front. x is to the left, z forward."""
        global nv
        for way in ((0, 1, 2, 3), (3, 2, 1, 0)) if both else ((0, 1, 2, 3),):
            for i in way:
                x, y, z = corners[i]
                wx, wz = self.x + x * self.c + z * self.s, self.z - x * self.s + z * self.c
                rgb = " ".join("%.2f" % min(1.0, t * light) for t in tint)
                out.append("v %.1f %.1f %.1f %s" % (wx, self.y + y, wz, rgb))
                out.append("vt %.2f %.2f" % uv[i])
            out.append("f " + " ".join(f"{nv + i}/{nv + i}" for i in (1, 2, 3, 4)))
            nv += 4

    def box(self, x0, x1, y0, y1, z0, z1, tint):
        q = self.quad
        q([(x0, y0, z1), (x1, y0, z1), (x1, y1, z1), (x0, y1, z1)], tint, 0.95)
        q([(x1, y0, z0), (x0, y0, z0), (x0, y1, z0), (x1, y1, z0)], tint, 0.75)
        q([(x1, y0, z1), (x1, y0, z0), (x1, y1, z0), (x1, y1, z1)], tint, 0.85)
        q([(x0, y0, z0), (x0, y0, z1), (x0, y1, z1), (x0, y1, z0)], tint, 0.85)
        q([(x0, y1, z1), (x1, y1, z1), (x1, y1, z0), (x0, y1, z0)], tint, 1.05)

    def round(self, cx, cz, rings, tint, sides=10, uv=None):
        """Rings of (height, radius) from the bottom up. A last radius of 0 is a tip."""
        for (ya, ra), (yb, rb) in zip(rings, rings[1:]):
            for i in range(sides):
                a, b = (2 * math.pi * k / sides for k in (i, i + 1))
                p = [(ya, ra, a), (ya, ra, b), (yb, rb, b), (yb, rb, a)]
                shade = 0.72 + 0.28 * math.cos((a + b) / 2 - 0.7)
                self.quad([(cx + r * math.sin(t), y, cz + r * math.cos(t)) for y, r, t in p], tint, shade,
                          uv or ((i / 5, 1), ((i + 1) / 5, 1), ((i + 1) / 5, 0), (i / 5, 0)))


def obj(name, texture):
    out.append(f"o m_moonshine_{name}\nusemtl {texture}")


# The middle of the strip: its edges are dark.
METAL = ((0.3, 0.9), (0.7, 0.9), (0.7, 0.1), (0.3, 0.1))

for n, at in STILLS.items():
    p = Place(at)
    # Under everything it goes a little into the ground, which isn't level.
    obj(f"fire_{n}", DARK)
    p.box(-27, 27, -14, 22, -27, 27, SOOT)
    obj(f"pot_{n}", IRON)
    p.round(0, 0, [(22, 22), (34, 28), (58, 27), (68, 18), (74, 9), (90, 8), (96, 0)], COPPER, sides=8, uv=METAL)
    # The arm goes over to the barrel, and down into it.
    p.quad([(4, 82, 4), (62, 74, 4), (62, 80, 4), (4, 90, 4)], COPPER, 0.9, METAL)
    p.quad([(62, 74, -4), (4, 82, -4), (4, 90, -4), (62, 80, -4)], COPPER, 0.7, METAL)
    p.quad([(4, 90, 4), (62, 80, 4), (62, 80, -4), (4, 90, -4)], COPPER, 1.0, METAL)
    p.round(64, 0, [(40, 4), (80, 4), (82, 0)], COPPER, sides=4, uv=METAL)
    obj(f"worm_{n}", PLANKS)
    p.round(64, 0, [(-12, 21), (20, 24), (52, 21), (50, 0)], GREY)
    obj(f"crates_{n}", CRATE)
    p.box(-78, -42, -12, 26, -16, 18, GREY)
    p.box(-74, -46, 26, 50, -12, 12, GREY)

for n, at in TENTS.items():
    p = Place(at)
    obj(f"tent_{n}", CANVAS)
    p.quad([(52, -10, 70), (52, -10, -70), (0, 82, -70), (0, 82, 70)], SAIL, 0.95,
           ((0, 2), (3, 2), (3, 0), (0, 0)), both=True)
    p.quad([(-52, -10, -70), (-52, -10, 70), (0, 82, 70), (0, 82, -70)], SAIL, 0.75,
           ((0, 2), (3, 2), (3, 0), (0, 0)), both=True)
    # Closed at the back.
    p.quad([(52, -10, -68), (-52, -10, -68), (0, 82, -68), (0, 82, -68)], SAIL, 0.6,
           ((0, 2), (2, 2), (1, 0), (1, 0)), both=True)

for n, at in WAGONS.items():
    p = Place(at)
    obj(f"wagon_{n}", BOARDS)
    p.box(-30, 30, 30, 36, -72, 72, GREY)
    p.box(-32, -28, 36, 58, -72, 72, GREY)
    p.box(28, 32, 36, 58, -72, 72, GREY)
    p.box(-28, 28, 36, 58, -72, -68, GREY)
    obj(f"wheels_{n}", WHEEL)
    for x in (-36, 36):
        for z in (-46, 46):
            for sy, sz in ((1, 1), (1, -1), (-1, 1), (-1, -1)):
                # The texture is a quarter: the hub is in its lower left corner.
                r = 27
                p.quad([(x, r, z), (x, r, z + sz * r), (x, r + sy * r, z + sz * r), (x, r + sy * r, z)],
                       GREY, 0.9, ((0, 1), (1, 1), (1, 0), (0, 0)), both=True)

p = Place(CHAIR)
obj("chair", BOARDS)
p.box(-11, 11, 20, 23, -11, 11, GREY)
for x in (-11, 8):
    p.box(x, x + 3, 0, 20, 8, 11, GREY)
    p.box(x, x + 3, 0, 48, -14, -11, GREY)
p.box(-8, 8, 30, 46, -14, -12, GREY)

obj("fuse", DARK)
flat = Place((0, 0, 0, 0.0))
for (ax, ay, az), (bx, by, bz) in zip(FUSE, FUSE[1:]):
    d = math.hypot(bx - ax, bz - az)
    sx, sz = (bz - az) / d * 2, -(bx - ax) / d * 2
    flat.quad([(ax - sx, ay, az - sz), (bx - sx, by, bz - sz), (bx + sx, by, bz + sz), (ax + sx, ay, az + sz)],
              SOOT, both=True)

if __name__ == "__main__":
    here = os.path.dirname(os.path.abspath(__file__))
    with open(os.path.join(here, "custom/m_moonshine/geometry.obj"), "w") as f:
        f.write("# Made by moonshine_stills.py\n" + "\n".join(out) + "\n")
