#!/usr/bin/env python3
"""Writes custom/m_last_stand/geometry.obj: the wagon the Gatling gun is on, what
Holloway's men hide behind, his tent, the ruins of the Campbell house and the grave.

Run it from anywhere after changing something here. The nodes in nodes.q have the
same names."""
import math
import os

import moonshine_stills as stills
from moonshine_stills import BOARDS, CANVAS, CRATE, DARK, GREY, PLANKS, SAIL, SOOT, WHEEL, Place

# x, the ground, z, and the way it faces.
WAGON = (18950, -613, -6650, 1.5)
# On their sides, across the slope.
TURNED = {
    1: (18250, -567, -6130, 1.75),
    2: (18760, -590, -6080, 1.4),
    3: (18120, -516, -5290, 1.5),
    4: (18600, -553, -5230, 1.7),
    5: (18330, -372, -4560, 1.55),
}
CRATES = {
    1: (18520, -583, -6180, 0.3),
    2: (18980, -603, -6150, 0.9),
    3: (18370, -532, -5330, 0.6),
    4: (18860, -578, -5310, 0.2),
    5: (18090, -372, -4560, 0.4),
    6: (18620, -365, -4570, 0.8),
}
TENTS = {
    1: (18350, -292, -4300, 0.0),
    2: (17750, -480, -5550, 0.7),
    3: (17600, -475, -5250, 1.1),
}
HOUSE = (36000, -1253, -9000, 0.35)
GRAVE = (35680, -1252, -8840, 0.35)
CHAR, OLD, STONE, SOIL = (0.2, 0.18, 0.17), (0.4, 0.37, 0.34), (0.55, 0.52, 0.48), (0.42, 0.33, 0.25)

out = stills.out


def obj(name, texture):
    out.append(f"o m_last_stand_{name}\nusemtl {texture}")


def wheel(p, x, y, z, flat=False, r=27):
    """The texture is a quarter: the hub is in its lower left corner."""
    for sy, sz in ((1, 1), (1, -1), (-1, 1), (-1, -1)):
        corners = [(0, 0), (0, sz * r), (sy * r, sz * r), (sy * r, 0)]
        if flat:
            q = [(x + a, y, z + b) for a, b in corners]
        else:
            q = [(x, y + a, z + b) for a, b in corners]
        p.quad(q, GREY, 0.9, ((0, 1), (1, 1), (1, 0), (0, 0)), both=True)


def scenery():
    out.clear()
    stills.nv = 0
    p = Place(WAGON)
    obj("wagon", BOARDS)
    p.box(-34, 34, 28, 36, -78, 78, GREY)
    p.box(-36, -32, 36, 50, -78, 78, GREY)
    p.box(32, 36, 36, 50, -78, 78, GREY)
    obj("wheels", WHEEL)
    for x in (-40, 40):
        for z in (-50, 50):
            wheel(p, x, 27, z)
    for n, at in TURNED.items():
        p = Place(at)
        obj(f"turned_{n}", BOARDS)
        # The bed stands on its edge, its sides reach back from it.
        p.box(-4, 4, -12, 62, -76, 76, GREY)
        p.box(4, 32, 56, 60, -76, 76, GREY)
        p.box(4, 32, -12, 0, -76, 76, GREY)
        obj(f"rims_{n}", WHEEL)
        for z in (-48, 48):
            wheel(p, -20, 62, z, flat=True)
    for n, at in CRATES.items():
        p = Place(at)
        obj(f"crates_{n}", CRATE)
        p.box(-44, -4, -12, 38, -20, 20, GREY)
        p.box(4, 42, -12, 36, -16, 22, GREY)
        p.box(-26, 12, 38, 70, -16, 16, GREY)
    for n, at in TENTS.items():
        p = Place(at)
        obj(f"tent_{n}", CANVAS)
        for s, light in ((1, 0.95), (-1, 0.75)):
            p.quad([(s * 62, -14, s * 84), (s * 62, -14, -s * 84), (0, 98, -s * 84), (0, 98, s * 84)], SAIL, light,
                   ((0, 2), (3, 2), (3, 0), (0, 0)), both=True)
    p = Place(HOUSE)
    obj("floor", BOARDS)
    p.box(-170, 170, -10, 4, -120, 120, OLD)
    obj("walls", PLANKS)
    # What the fire left of them: post after post, some burned lower than others.
    for i, high in enumerate((112, 96, 70, 44, 26, 34, 18, 60, 88, 104)):
        p.box(-170 + 34 * i, -136 + 34 * i, 0, high, -120, -112, CHAR if i % 3 else OLD)
    for i, high in enumerate((90, 52, 30, 16, 22, 48, 74)):
        p.box(-170, -162, 0, high, -112 + 33 * i, -79 + 33 * i, OLD if i % 3 else CHAR)
    for i, high in enumerate((100, 80, 38, 14)):
        p.box(162, 170, 0, high, -112 + 33 * i, -79 + 33 * i, CHAR)
    for x, high in ((-166, 82), (-60, 24), (62, 58), (166, 40)):
        p.box(x - 6, x + 6, 0, high, 110, 122, CHAR)
    obj("chimney", DARK)
    p.box(120, 176, -10, 70, -40, 40, STONE)
    p.box(132, 170, 70, 178, -24, 24, STONE)
    obj("beams", PLANKS)
    p.quad([(-150, 6, -20), (60, 6, 40), (60, 20, 40), (-150, 60, -20)], CHAR, both=True)
    p.quad([(-90, 5, 90), (100, 5, -60), (100, 74, -60), (-90, 14, 90)], CHAR, 0.8, both=True)
    p = Place(GRAVE)
    obj("mound", DARK)
    p.quad([(-22, -4, 50), (22, -4, 50), (10, 11, 38), (-10, 11, 38)], SOIL, 1.2)
    p.quad([(22, -4, 50), (22, -4, -50), (10, 11, -38), (10, 11, 38)], SOIL, 1.1)
    p.quad([(-22, -4, -50), (-22, -4, 50), (-10, 11, 38), (-10, 11, -38)], SOIL, 1.0)
    p.quad([(22, -4, -50), (-22, -4, -50), (-10, 11, -38), (10, 11, -38)], SOIL, 0.9)
    p.quad([(-10, 11, 38), (10, 11, 38), (10, 11, -38), (-10, 11, -38)], SOIL, 1.3)
    obj("cross", PLANKS)
    p.box(-4, 4, -8, 62, -58, -53, OLD)
    p.box(-22, 22, 38, 47, -59, -52, OLD)
    return "# Made by last_stand.py\n" + "\n".join(out) + "\n"


if __name__ == "__main__":
    here = os.path.dirname(os.path.abspath(__file__))
    with open(os.path.join(here, "custom/m_last_stand/geometry.obj"), "w") as f:
        f.write(scenery())
