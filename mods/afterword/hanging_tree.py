#!/usr/bin/env python3
"""Writes custom/m_in_your_name/geometry.obj: the dead tree on the road to Dodge with
the rope on it, the box under it, and the wagons and crates around it.

Run it from anywhere after changing something here. The nodes in nodes.q have the
same names."""
import math
import os

import moonshine_stills as stills
from moonshine_stills import BOARDS, CRATE, GREY, PLANKS, WHEEL, Place

# x, the ground, z, and the way it faces.
TREE = (42800, -1335, -7700, 0.0)
BOX = (42690, -1335, -7700, 0.0)
WAGONS = {
    1: (42330, -1335, -7960, 0.5),
    2: (42280, -1335, -7420, -0.4),
    3: (43080, -1335, -8050, 1.4),
}
CRATES = {
    1: (42420, -1335, -8260, 0.3),
    2: (42120, -1335, -7690, 0.8),
    3: (42560, -1335, -7300, 0.1),
}
BARK, ROPE = (0.42, 0.36, 0.31), (0.75, 0.65, 0.45)
# How high the branch is where the rope hangs, and the noose.
BRANCH, NOOSE = 212, 84

out = stills.out


def obj(name, texture):
    out.append(f"o m_in_your_name_{name}\nusemtl {texture}")


def limb(place, points, tint, sides=6):
    """A branch through points of (x, y, z, radius)."""
    rings = []
    for i, (x, y, z, r) in enumerate(points):
        a, b = points[max(i - 1, 0)], points[min(i + 1, len(points) - 1)]
        d = [b[k] - a[k] for k in range(3)]
        length = math.hypot(*d)
        d = [k / length for k in d]
        # Two directions across it.
        up = (0, 0, 1) if abs(d[1]) > 0.7 else (0, 1, 0)
        u = [d[1] * up[2] - d[2] * up[1], d[2] * up[0] - d[0] * up[2], d[0] * up[1] - d[1] * up[0]]
        length = math.hypot(*u)
        u = [k / length for k in u]
        v = [d[1] * u[2] - d[2] * u[1], d[2] * u[0] - d[0] * u[2], d[0] * u[1] - d[1] * u[0]]
        rings.append([
            tuple(p + r * (math.cos(t) * uu + math.sin(t) * vv) for p, uu, vv in zip((x, y, z), u, v))
            for t in (2 * math.pi * k / sides for k in range(sides + 1))
        ])
    for n, (low, high) in enumerate(zip(rings, rings[1:])):
        for k in range(sides):
            light = 0.8 + 0.25 * math.cos(2 * math.pi * k / sides)
            place.quad([low[k], low[k + 1], high[k + 1], high[k]], tint, light,
                       ((k / 3, n + 1), ((k + 1) / 3, n + 1), ((k + 1) / 3, n), (k / 3, n)), both=True)


def scenery():
    out.clear()
    stills.nv = 0
    p = Place(TREE)
    obj("tree", PLANKS)
    limb(p, [(0, -20, 0, 34), (4, 40, 2, 24), (-4, 120, 0, 20), (6, 190, 4, 17), (14, 260, 10, 10), (30, 330, 4, 3)], BARK, 8)
    obj("branches", PLANKS)
    limb(p, [(0, 165, 0, 13), (-50, 200, 0, 10), (-112, 216, 0, 8), (-170, 236, 8, 5), (-215, 280, 4, 1)], BARK)
    limb(p, [(6, 190, 4, 11), (60, 240, 20, 8), (105, 300, 40, 5), (120, 360, 30, 1)], BARK)
    limb(p, [(4, 215, 4, 9), (-10, 270, -50, 6), (-40, 330, -80, 1)], BARK)
    limb(p, [(0, 140, 0, 8), (20, 170, 60, 5), (14, 215, 105, 1)], BARK)
    limb(p, [(-112, 216, 0, 5), (-130, 260, -40, 1)], BARK, 4)
    obj("rope", PLANKS)
    p = Place(BOX)
    limb(p, [(0, BRANCH + 8, 0, 1.4), (0, NOOSE + 10, 0, 1.4)], ROPE, 4)
    # The noose, around the neck.
    ring = [(6 * math.cos(t), NOOSE + 2 + 8 * math.sin(t), 0, 1.2) for t in (2 * math.pi * k / 10 for k in range(11))]
    limb(p, ring, ROPE, 4)
    # Without this the rope is solid, and she stands on the noose.
    out.append("usemtl collision")
    p.quad([(0, -200, 0), (4, -200, 0), (4, -196, 0), (0, -196, 0)], GREY)
    obj("box", CRATE)
    p.box(-16, 16, -6, 30, -16, 16, GREY)
    for n, at in WAGONS.items():
        p = Place(at)
        obj(f"wagon_{n}", BOARDS)
        p.box(-30, 30, 30, 36, -72, 72, GREY)
        p.box(-32, -28, 36, 62, -72, 72, GREY)
        p.box(28, 32, 36, 62, -72, 72, GREY)
        p.box(-28, 28, 36, 62, -72, -68, GREY)
        obj(f"wheels_{n}", WHEEL)
        for x in (-36, 36):
            for z in (-46, 46):
                for sy, sz in ((1, 1), (1, -1), (-1, 1), (-1, -1)):
                    # The texture is a quarter: the hub is in its lower left corner.
                    r = 27
                    p.quad([(x, r, z), (x, r, z + sz * r), (x, r + sy * r, z + sz * r), (x, r + sy * r, z)],
                           GREY, 0.9, ((0, 1), (1, 1), (1, 0), (0, 0)), both=True)
    for n, at in CRATES.items():
        p = Place(at)
        obj(f"crates_{n}", CRATE)
        p.box(-44, -4, -8, 40, -20, 20, GREY)
        p.box(4, 42, -8, 38, -16, 22, GREY)
        p.box(-26, 12, 40, 74, -16, 16, GREY)
    return "# Made by hanging_tree.py\n" + "\n".join(out) + "\n"


if __name__ == "__main__":
    here = os.path.dirname(os.path.abspath(__file__))
    with open(os.path.join(here, "custom/m_in_your_name/geometry.obj"), "w") as f:
        f.write(scenery())
