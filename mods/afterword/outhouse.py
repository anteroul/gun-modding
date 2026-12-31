#!/usr/bin/env python3
"""Writes the outhouse at Magruder's mine, twice: missions/m_s_master/geometry.obj for
free roam and custom/m_outhouse/geometry.obj for the mission, where the door opens.
The challenge board in Empire is in the free roam one too: challenge_board.py.

Run it from anywhere after changing something here. The nodes have the same names."""
import math
import os

import challenge_board

# From Hecht Ranch, which has the only outhouse of the game.
PLANKS, ROOF = "0x7318556a", "0x6657a01e"
OUTSIDE, INSIDE, DARK = (0.62, 0.61, 0.6), (0.24, 0.23, 0.22), (0.05, 0.05, 0.06)

# The ground, against the long building on the west side of the yard. The door faces
# the yard, along +x.
AT, YAW = (22503.0, -289.0, -22200.0), math.pi / 2

# Half the width and depth, the floor, and the top of the walls behind and in front.
W, D, FLOOR, BACK, FRONT = 33, 30, 8, 96, 116
DOOR, LINTEL = 18, 92


class Scenery:
    def __init__(self, prefix):
        self.out, self.n = [], 0
        self.place(prefix, AT, YAW)

    def place(self, prefix, at, yaw):
        """What comes next stands at at, and its front is turned by yaw from +z."""
        self.prefix, self.at, self.yaw = prefix, at, yaw

    def obj(self, name, texture, marks=" unmarked"):
        """Without marks, because the one of an explosion would paint all of it black."""
        self.out.append(f"o {self.prefix}_{name}{marks}\nusemtl {texture}")

    def quad(self, corners, tint, light=1.0, scale=(37, 97), uv=None):
        """Four corners, counter-clockwise from the front. x is to the right of somebody
        who looks at the door, z is towards him."""
        s, c = math.sin(self.yaw), math.cos(self.yaw)
        for i, (x, y, z) in enumerate(corners):
            rgb = " ".join("%.2f" % (t * light) for t in tint)
            self.out.append("v %.1f %.1f %.1f %s" % (
                self.at[0] + x * c + z * s, self.at[1] + y, self.at[2] - x * s + z * c, rgb))
            across = x if abs(corners[0][0] - corners[1][0]) > abs(corners[0][2] - corners[1][2]) else z
            u, v = uv[i] if uv else (across / scale[0], y / scale[1])
            self.out.append("vt %.2f %.2f" % (u, v))
        self.out.append("f " + " ".join(f"{self.n + i}/{self.n + i}" for i in range(1, len(corners) + 1)))
        self.n += len(corners)

    def wall(self, corners, light):
        """Seen from both sides, and dark on the inside."""
        self.quad(corners, OUTSIDE, light)
        self.quad(corners[::-1], INSIDE)

    def walls(self):
        self.obj("walls", PLANKS)
        low = -6
        self.wall([(-W, low, D), (-DOOR, low, D), (-DOOR, LINTEL, D), (-W, LINTEL, D)], 1.0)
        self.wall([(DOOR, low, D), (W, low, D), (W, LINTEL, D), (DOOR, LINTEL, D)], 1.0)
        self.wall([(-W, LINTEL, D), (W, LINTEL, D), (W, FRONT, D), (-W, FRONT, D)], 0.95)
        self.wall([(-DOOR, low, D), (DOOR, low, D), (DOOR, FLOOR, D), (-DOOR, FLOOR, D)], 0.8)
        self.wall([(W, low, D), (W, low, -D), (W, BACK, -D), (W, FRONT, D)], 0.8)
        self.wall([(-W, low, -D), (-W, low, D), (-W, FRONT, D), (-W, BACK, -D)], 0.7)
        self.wall([(W, low, -D), (-W, low, -D), (-W, BACK, -D), (W, BACK, -D)], 0.6)
        self.obj("inside", PLANKS)
        flat = lambda y, z0, z1: [(-W, y, z1), (W, y, z1), (W, y, z0), (-W, y, z0)]
        for corners in (flat(FLOOR, -D, D), flat(26, -D, -14)):
            self.quad(corners, INSIDE, 1.2, uv=[(0, 0), (1.7, 0), (1.7, 0.4), (0, 0.4)])
        self.quad([(-W, FLOOR, -14), (W, FLOOR, -14), (W, 26, -14), (-W, 26, -14)], INSIDE, 1.1)
        r = [(8 * math.sin(a), 26.4, -22 + 6 * math.cos(a)) for a in (i * math.pi / 4 for i in range(8))]
        self.quad(r, DARK)

    def roof(self):
        self.obj("roof", ROOF)
        x, slope = W + 5, (FRONT - BACK) / (2 * D)
        y = lambda z: BACK + (z + D) * slope + 1
        a, b = -D - 5, D + 8
        uv = [(0, 1), (1, 1), (1, 0), (0, 0)]
        top = [(-x, y(b) + 3, b), (x, y(b) + 3, b), (x, y(a) + 3, a), (-x, y(a) + 3, a)]
        low = [(p, q - 3, r) for p, q, r in top]
        self.quad(top, (0.55, 0.55, 0.58), uv=uv)
        self.quad(low[::-1], INSIDE, uv=uv)
        for i, light in enumerate((0.8, 0.6, 0.5, 0.7)):
            k = (i + 1) % 4
            self.quad([low[i], low[k], top[k], top[i]], (0.45, 0.42, 0.4), light, uv=[(0, 0.05), (1, 0.05), (1, 0), (0, 0)])

    def door(self, name, swing=0.0):
        """Hinged at x = -DOOR. A moon is cut out of it, as the custom was."""
        self.obj(name, PLANKS, marks="")
        s, c = math.sin(swing), math.cos(swing)

        def at(x, y, z):
            return (-DOOR + x * c - z * s, y, D + x * s + z * c)

        w, lo, hi = 2 * DOOR, FLOOR, LINTEL
        faces = [
            ([(0, lo, 2), (w, lo, 2), (w, hi, 2), (0, hi, 2)], 1.3),
            ([(w, lo, 0), (0, lo, 0), (0, hi, 0), (w, hi, 0)], 0.6),
            ([(w, lo, 2), (w, lo, 0), (w, hi, 0), (w, hi, 2)], 0.8),
            ([(0, hi, 2), (w, hi, 2), (w, hi, 0), (0, hi, 0)], 1.0),
        ]
        for corners, light in faces:
            uv = [(p[0] / 37 + 0.3, p[1] / 97) for p in corners]
            self.quad([at(*p) for p in corners], OUTSIDE, light, uv=uv)
        # Two boards across, and a handle.
        for y in (22, 72):
            self.quad([at(2, y, 2.6), at(w - 2, y, 2.6), at(w - 2, y + 6, 2.6), at(2, y + 6, 2.6)], OUTSIDE, 0.8,
                      uv=[(0, 0), (0, 0.4), (0.15, 0.4), (0.15, 0)])
        self.quad([at(w - 6, 46, 3), at(w - 3, 46, 3), at(w - 3, 54, 3), at(w - 6, 54, 3)], DARK)
        # The moon, as strips between its two curves.
        n, r, mid, y0 = 8, 7.0, w / 2 + 2, 63.0
        curve = []
        for i in range(n + 1):
            a = math.pi * i / n
            y = y0 + r * 0.92 * math.cos(a)
            curve.append((mid - r * math.sin(a) - 1, mid - r * 0.35 * math.sin(a) - 1, y))
        for (l0, r0, ya), (l1, r1, yb) in zip(curve, curve[1:]):
            for z, way in ((2.3, 1), (-0.3, -1)):
                self.quad([at(*p, z) for p in ((l1, yb), (r1, yb), (r0, ya), (l0, ya))][::way], DARK)

    def save(self, *path):
        at = os.path.join(os.path.dirname(os.path.abspath(__file__)), *path)
        os.makedirs(os.path.dirname(at), exist_ok=True)
        with open(at, "w") as f:
            f.write("# Written by outhouse.py.\n" + "\n".join(self.out) + "\n")


for prefix, path, opens in (
    ("afterword_outhouse", ("missions", "m_s_master", "geometry.obj"), False),
    ("m_outhouse", ("custom", "m_outhouse", "geometry.obj"), True),
):
    g = Scenery(prefix)
    g.walls()
    g.roof()
    g.door("door")
    if opens:
        g.door("door_open", 1.9)
    else:
        challenge_board.add(g)
    g.save(*path)
