#!/usr/bin/env python3
"""Writes custom/m_empire_bank/geometry.obj: the safe behind the counter, and
its door as an object of its own, so that it can be blown off.

Run it from anywhere after changing something here."""
import os

# In m_js's textures, from the safe on the Morning Star.
PLATE, FRONT, DIAL, BLACK = "0x1ad0dad6", "0xf62e5415", "0xc37babb5", "0xc7e9865d"
X0, X1 = 4532.0, 4588.0
Y0, Y1 = -103.0, -31.0
Z0, Z1 = -1276.0, -1230.0  # the door is at Z0, facing the counter
RIM = 5.0
out, nv = [], 0


def quad(p, light, uv=((0, 1), (1, 1), (1, 0), (0, 0))):
    """Four corners, counter-clockwise from the front."""
    global nv
    out.extend("v %.1f %.1f %.1f %.2f %.2f %.2f" % (*c, light, light, light) for c in p)
    out.extend("vt %.2f %.2f" % t for t in uv)
    out.append("f " + " ".join(f"{nv + i}/{nv + i}" for i in (1, 2, 3, 4)))
    nv += 4


def front(x0, x1, y0, y1, z, light):
    quad([(x1, y0, z), (x0, y0, z), (x0, y1, z), (x1, y1, z)], light)


def box(x0, x1, y0, y1, z0, z1, light, open_front=False):
    if not open_front:
        front(x0, x1, y0, y1, z0, light)
    quad([(x0, y0, z0), (x0, y0, z1), (x0, y1, z1), (x0, y1, z0)], light * 0.8)
    quad([(x1, y0, z1), (x1, y0, z0), (x1, y1, z0), (x1, y1, z1)], light * 0.8)
    quad([(x1, y1, z0), (x0, y1, z0), (x0, y1, z1), (x1, y1, z1)], light * 1.1)


def obj(name, texture):
    out.append(f"o m_empire_bank_{name}\nusemtl {texture}")


obj("safe", PLATE)
box(X0, X1, Y0, Y1, Z0, Z1, 0.42, open_front=True)
# The rim around the opening.
front(X0, X0 + RIM, Y0, Y1, Z0, 0.45)
front(X1 - RIM, X1, Y0, Y1, Z0, 0.45)
front(X0 + RIM, X1 - RIM, Y0, Y0 + RIM, Z0, 0.45)
front(X0 + RIM, X1 - RIM, Y1 - RIM, Y1, Z0, 0.45)
obj("inside", BLACK)
front(X0 + RIM, X1 - RIM, Y0 + RIM, Y1 - RIM, Z0 + 1, 0.3)
obj("door", PLATE)
box(X0 + 3, X1 - 3, Y0 + 3, Y1 - 3, Z0 - 4, Z0, 0.5)
obj("front", FRONT)
front(X0 + 5, X1 - 5, Y0 + 5, Y1 - 5, Z0 - 4.5, 0.5)
obj("dial", DIAL)
front((X0 + X1) / 2 - 7, (X0 + X1) / 2 + 7, -74, -60, Z0 - 5, 0.5)

here = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(here, "custom/m_empire_bank/geometry.obj"), "w") as f:
    f.write("# Made by bank_safe.py\n" + "\n".join(out) + "\n")
