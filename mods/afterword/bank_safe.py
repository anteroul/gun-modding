#!/usr/bin/env python3
"""Writes custom/m_empire_bank/geometry.obj: the cellar under the bank with the safe in
it, and the door in the hall that leads there. The safe's door is an object of its own,
so that it can be blown off. The cellar is far below the town, where nothing else is.

Run it from anywhere after changing something here."""
import math
import os

# In m_js's textures, from the safe on the Morning Star.
PLATE, FRONT, DIAL, BLACK = "0x1ad0dad6", "0xf62e5415", "0xc37babb5", "0xc7e9865d"
# From the town around the bank, which is always there when the mission is.
STONE, EARTH, PLANKS, CRATE = "0x0e38ed4a", "0xeb479489", "0xd21bd4eb", "0x2fc5849d"
STAVES, LID, DOOR = "0xca6856ac", "0x532ea946", "0xdce9b0d3"

# The cellar, and the lamp on its ceiling and the one by the steps: x, y, z.
W, E, S, N = 4380.0, 4700.0, -2080.0, -1580.0
FLOOR, TOP = -1000.0, -845.0
LAMPS = [(4470.0, -885.0, -1720.0, 1.0), (4610.0, -885.0, -1960.0, 0.75)]

# The safe stands against the wall at the far end, with its door to the steps.
X0, X1 = 4512.0, 4568.0
Y0, Y1 = FLOOR, FLOOR + 72
Z0, Z1 = -1640.0, -1594.0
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
front((X0 + X1) / 2 - 7, (X0 + X1) / 2 + 7, Y0 + 29, Y0 + 43, Z0 - 5, 0.5)



def lit(x, y, z):
    """The game doesn't light scenery, so the lamps are in the colors."""
    near = sum(power * math.exp(-((x - a) ** 2 + (y - b) ** 2 + (z - c) ** 2) / 150.0**2) for a, b, c, power in LAMPS)
    return 0.2 + 0.55 * min(near, 1.0)


def grid(at, u, v, uv, tint=1.0, step=40.0):
    """A wall from a corner along u and up v, in pieces small enough for the light. Its
    front is where u to v is counter-clockwise. uv is how often the texture repeats."""
    global nv
    nu, nw = (max(1, round(math.sqrt(sum(c * c for c in e)) / step)) for e in (u, v))
    for i in range(nu):
        for j in range(nw):
            for a, b in ((i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1)):
                x, y, z = (at[k] + u[k] * a / nu + v[k] * b / nw for k in range(3))
                light = tint * lit(x, y, z)
                out.append("v %.1f %.1f %.1f %.2f %.2f %.2f" % (x, y, z, light, light * 0.84, light * 0.62))
                out.append("vt %.2f %.2f" % (uv[0] * a / nu, uv[1] * (1 - b / nw)))
            out.append("f " + " ".join(f"{nv + n}/{nv + n}" for n in (1, 2, 3, 4)))
            nv += 4


def block(x0, x1, y0, y1, z0, z1, uv=(1, 1), tint=1.0):
    """A box without a bottom."""
    w, h, d = x1 - x0, y1 - y0, z1 - z0
    grid((x1, y0, z0), (-w, 0, 0), (0, h, 0), uv, tint)
    grid((x0, y0, z1), (w, 0, 0), (0, h, 0), uv, tint)
    grid((x0, y0, z0), (0, 0, d), (0, h, 0), uv, tint)
    grid((x1, y0, z1), (0, 0, -d), (0, h, 0), uv, tint)
    grid((x0, y1, z1), (w, 0, 0), (0, 0, -d), uv, tint * 1.1)


def solid(*corners):
    """What stops people, where the pieces for the light would be too many."""
    global nv
    out.append("usemtl collision")
    for quad_ in corners:
        out.extend("v %.1f %.1f %.1f" % c for c in quad_)
        out.append("f " + " ".join(str(nv + n) for n in (1, 2, 3, 4)))
        out.extend("vt 0 0" for _ in range(4))
        nv += 4


obj("cellar_floor", EARTH)
grid((W, FLOOR, N), (E - W, 0, 0), (0, 0, S - N), (3, 5))
solid([(W - 40, FLOOR, N + 40), (E + 40, FLOOR, N + 40), (E + 40, FLOOR, S - 40), (W - 40, FLOOR, S - 40)])
obj("cellar_walls", STONE)
high = TOP - FLOOR
grid((E, FLOOR, N), (W - E, 0, 0), (0, high, 0), (3, 1.5))
grid((W, FLOOR, S), (E - W, 0, 0), (0, high, 0), (3, 1.5))
grid((W, FLOOR, N), (0, 0, S - N), (0, high, 0), (5, 1.5))
grid((E, FLOOR, S), (0, 0, N - S), (0, high, 0), (5, 1.5))
solid([(E, FLOOR, N), (W, FLOOR, N), (W, TOP, N), (E, TOP, N)],
      [(W, FLOOR, S), (E, FLOOR, S), (E, TOP, S), (W, TOP, S)],
      [(W, FLOOR, N), (W, FLOOR, S), (W, TOP, S), (W, TOP, N)],
      [(E, FLOOR, S), (E, FLOOR, N), (E, TOP, N), (E, TOP, S)])
obj("cellar_ceiling", PLANKS)
grid((W, TOP, S), (E - W, 0, 0), (0, 0, N - S), (3, 5), 0.8)
for z in range(-2010, -1600, 100):
    grid((W, TOP - 14, z), (E - W, 0, 0), (0, 0, 14), (5, 0.2), 0.7)
    grid((E, TOP - 14, z), (W - E, 0, 0), (0, 14, 0), (5, 0.2), 0.7)
    grid((W, TOP - 14, z + 14), (E - W, 0, 0), (0, 14, 0), (5, 0.2), 0.7)
solid([(W, TOP, S), (E, TOP, S), (E, TOP, N), (W, TOP, N)])
# Up to the door. Nobody climbs them: from the third on they are a wall to Colton.
obj("cellar_steps", PLANKS)
for i in range(5):
    block(4580, 4640, FLOOR, FLOOR + 12 * (i + 1), S, S + 22 * (5 - i), (1, 0.3))
obj("cellar_door", DOOR)
grid((4588, FLOOR + 60, S + 1), (44, 0, 0), (0, 86, 0), (1, 1), 1.2)
obj("cellar_crates", CRATE)
block(4384, 4424, FLOOR, FLOOR + 40, -1900, -1860)
block(4386, 4426, FLOOR, FLOOR + 40, -1856, -1816)
block(4388, 4422, FLOOR + 40, FLOOR + 74, -1880, -1846)
block(4650, 4696, FLOOR, FLOOR + 46, -1640, -1594)
obj("cellar_barrels", STAVES)
CASKS = [(4674, -1850), (4676, -1806), (4672, -1762), (4404, -1610)]
for x, z in CASKS:
    for i in range(8):
        a, b = (2 * math.pi * n / 8 for n in (i, i + 1))
        for y0, y1, r0, r1 in ((0, 24, 16, 20), (24, 48, 20, 16)):
            corners = [(x + r * math.sin(t), FLOOR + y, z + r * math.cos(t)) for y, r, t in
                       ((y0, r0, a), (y0, r0, b), (y1, r1, b), (y1, r1, a))]
            quad(corners, lit(x, FLOOR + 30, z) * (0.8 + 0.2 * math.cos(a - 0.7)),
                 ((i / 4, 1 - y0 / 48), ((i + 1) / 4, 1 - y0 / 48), ((i + 1) / 4, 1 - y1 / 48), (i / 4, 1 - y1 / 48)))
    solid([(x + 18, FLOOR, z - 18), (x - 18, FLOOR, z - 18), (x - 18, FLOOR + 48, z - 18), (x + 18, FLOOR + 48, z - 18)],
          [(x - 18, FLOOR, z + 18), (x + 18, FLOOR, z + 18), (x + 18, FLOOR + 48, z + 18), (x - 18, FLOOR + 48, z + 18)],
          [(x - 18, FLOOR, z - 18), (x - 18, FLOOR, z + 18), (x - 18, FLOOR + 48, z + 18), (x - 18, FLOOR + 48, z - 18)],
          [(x + 18, FLOOR, z + 18), (x + 18, FLOOR, z - 18), (x + 18, FLOOR + 48, z - 18), (x + 18, FLOOR + 48, z + 18)],
          [(x - 18, FLOOR + 48, z + 18), (x + 18, FLOOR + 48, z + 18), (x + 18, FLOOR + 48, z - 18), (x - 18, FLOOR + 48, z - 18)])
    out.append(f"usemtl {STAVES}")
obj("cellar_lids", LID)
for x, z in CASKS:
    grid((x - 16, FLOOR + 47.5, z + 16), (32, 0, 0), (0, 0, -32), (1, 1))
obj("cellar_lamps", PLANKS)
for x, y, z, _ in LAMPS:
    quad([(x + 1, y, z), (x - 1, y, z), (x - 1, TOP, z), (x + 1, TOP, z)], 0.3)
    quad([(x - 1, y, z), (x + 1, y, z), (x + 1, TOP, z), (x - 1, TOP, z)], 0.3)
    block(x - 5, x + 5, y - 14, y, z - 5, z + 5, (0.2, 0.2), 1.5)
# In the bank itself, under the stairs.
obj("hall_door", DOOR)
quad([(4622, -103, -1672), (4622, -103, -1628), (4622, -17, -1628), (4622, -17, -1672)], 0.4)

here = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(here, "custom/m_empire_bank/geometry.obj"), "w") as f:
    f.write("# Made by bank_safe.py\n" + "\n".join(out) + "\n")
