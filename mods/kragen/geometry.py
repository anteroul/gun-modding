#!/usr/bin/env python3
"""Writes custom/m_kragen/geometry.obj: the log palisade across the hilltop,
and the walls that replace the mill's own (which have no openings).

Run it from anywhere after changing something here."""
import math, os, random

WOOD = "0x2f61508a"  # planks, in m_bo's textures
X = 12100.0  # the palisade runs north to south
GATE = (-18235.0, -18105.0)
# Ground height along it, every 20 units from z = -18500.
GROUND = [830, 837, 843, 835, 805, 773, 751, 749, 746, 744, 741, 743, 745, 748,
          751, 753, 756, 758, 759, 761, 762, 764, 765, 766, 768, 769, 771, 771,
          772, 772, 773, 775, 776, 777, 778, 780, 781, 783, 785, 810, 837, 847,
          844, 839, 817, 799, 802, 804, 807, 810, 814, 817, 818, 819, 846, 895]

rng = random.Random(1)
out, nv, nt = [], 0, 0


def ground(z):
    i = min(max((z + 18500) / 20, 0), len(GROUND) - 1.001)
    a = int(i)
    return GROUND[a] + (GROUND[a + 1] - GROUND[a]) * (i - a)


def face(points, uvs=None, colors=None):
    global nv, nt
    for i, p in enumerate(points):
        out.append("v %.2f %.2f %.2f" % tuple(p) + (" %.2f %.2f %.2f" % colors[i] if colors else ""))
    for t in uvs or []:
        out.append("vt %.3f %.3f" % tuple(t))
    n = len(points)
    if uvs:
        out.append("f " + " ".join(f"{nv + i + 1}/{nt + i + 1}" for i in range(n)))
        nt += n
    else:
        out.append("f " + " ".join(str(nv + i + 1) for i in range(n)))
    nv += n


def add(a, b, k=1.0):
    return tuple(x + y * k for x, y in zip(a, b))


def log(base, top, r, tip=0.0, sides=6):
    """A round log from base to top, with a point of length tip on the end."""
    d = [b - a for a, b in zip(base, top)]
    n = math.sqrt(sum(x * x for x in d))
    d = [x / n for x in d]
    u = (1.0, 0.0, 0.0) if abs(d[0]) < 0.7 else (0.0, 1.0, 0.0)
    v = (d[1] * u[2] - d[2] * u[1], d[2] * u[0] - d[0] * u[2], d[0] * u[1] - d[1] * u[0])
    m = math.sqrt(sum(x * x for x in v))
    v = tuple(x / m for x in v)
    u = (v[1] * d[2] - v[2] * d[1], v[2] * d[0] - v[0] * d[2], v[0] * d[1] - v[1] * d[0])
    spin, shift = rng.random(), rng.random()
    ring = []
    for i in range(sides):
        a = 2 * math.pi * (i + spin) / sides
        ring.append(tuple(r * (math.cos(a) * p + math.sin(a) * q) for p, q in zip(u, v)))
    # Light from the south-west and above, a little different for every log.
    age = rng.uniform(0.85, 1.1)

    def shade(p, low):
        n = [x / r for x in p]
        k = age * (0.33 + 0.17 * max(0, -0.5 * n[0] + 0.3 * n[1] + 0.8 * n[2])) * low
        return (k, k * 0.86, k * 0.72)

    foot = 0.6 if d[1] > 0.7 else 1.0
    # One plank of the texture goes around half the log.
    for i in range(sides):
        a, b = ring[i], ring[(i + 1) % sides]
        s, t = (i % 3) / 12 + 0.02, (i % 3 + 1) / 12 + 0.02
        h = n / 128
        face([add(base, a), add(base, b), add(top, b), add(top, a)],
             [(s, shift + h), (t, shift + h), (t, shift), (s, shift)],
             [shade(a, foot), shade(b, foot), shade(b, 1), shade(a, 1)])
        end = add(top, d, tip)
        face([add(top, a), add(top, b), end], [(s, shift), (t, shift), ((s + t) / 2, shift - 0.15)],
             [shade(a, 1.1), shade(b, 1.1), shade(a, 1.25)])


def box(lo, hi):
    (a, b, c), (x, y, z) = lo, hi
    for f in ([(a, b, z), (x, b, z), (x, y, z), (a, y, z)],
              [(x, b, c), (a, b, c), (a, y, c), (x, y, c)],
              [(x, b, z), (x, b, c), (x, y, c), (x, y, z)],
              [(a, b, c), (a, b, z), (a, y, z), (a, y, c)],
              [(a, y, z), (x, y, z), (x, y, c), (a, y, c)],
              [(a, b, c), (x, b, c), (x, b, z), (a, b, z)]):
        face(f)


def wall(name, z0, z1):
    out.append(f"o {name}\nusemtl {WOOD}")
    n = round((z1 - z0) / 21)
    step = (z1 - z0) / n
    for i in range(n):
        z = z0 + (i + 0.5) * step
        g = ground(z)
        h = 128 + rng.uniform(-7, 7)
        x = X + rng.uniform(-2, 2)
        log((x, g - 30, z), (x + rng.uniform(-2, 2), g + h, z), 11.5 + rng.uniform(-1, 1), 20)
    for up in (45, 100):  # rails on the inside
        log((X + 15, ground(z0) + up, z0), (X + 15, ground(z1) + up, z1), 6)
    out.append("usemtl collision")
    parts = max(1, round((z1 - z0) / 60))
    for i in range(parts):
        a, b = z0 + (z1 - z0) * i / parts, z0 + (z1 - z0) * (i + 1) / parts
        gs = [ground(a), ground(b)]
        box((X - 12, min(gs) - 40, a), (X + 12, max(gs) + 145, b))


names = []
z = -18500.0
sections = [(-18500, -18368), (-18368, GATE[0] - 14)]
south = [GATE[1] + 14 + (-17400 - GATE[1] - 14) * i / 5 for i in range(6)]
sections += list(zip(south, south[1:]))
for i, (a, b) in enumerate(sections):
    wall(f"m_kragen_wall_{i + 1:02}", a, b)

out.append(f"o m_kragen_gate\nusemtl {WOOD}")
posts = [GATE[0] - 2, GATE[1] + 2]
for z in posts:
    log((X, ground(z) - 30, z), (X, ground(z) + 205, z), 16, 24, 8)
top = max(ground(z) for z in posts) + 172
for dx in (-17, 17):
    log((X + dx, top, posts[0] - 34), (X + dx, top + 3, posts[1] + 34), 9)
# The doors stand open, against the inside.
for z, way in ((GATE[0] + 14, 1), (GATE[1] - 14, -1)):
    for i in range(3):
        x = X + 28 + i * 21
        g = ground(z) + 4
        log((x, g, z), (x, g + 118, z), 10, 14)
    for up in (30, 90):
        log((X + 14, ground(z) + up, z + way * 12), (X + 84, ground(z) + up, z + way * 12), 5)
out.append("usemtl collision")
for z in posts:
    box((X - 15, ground(z) - 40, z - 15), (X + 15, ground(z) + 215, z + 15))
for z in (GATE[0] + 14, GATE[1] - 14):
    box((X + 15, ground(z) - 20, z - 10), (X + 84, ground(z) + 130, z + 10))

# The mill: the same outline as the game's, but open where the boards are gone.
out.append("o m_kragen_mill\nusemtl collision")
x0, x1, z0, z1, floor, eave = 12980, 13509, -18029, -17819, 909, 1040
box((x0, 720, z0), (x1, floor, z1))
box((x0, floor, z0), (x1, eave, z0 + 10))
box((x0, floor, z1 - 10), (x1, eave, z1))
box((x1 - 10, floor, z0 + 10), (x1, eave, z1 - 10))
box((x0, floor, z0 + 10), (x0 + 10, eave, -18008))
box((x0, floor, -17910), (x0 + 10, eave, z1 - 10))
box((x0, floor, -18008), (x0 + 10, floor + 18, -17910))
box((x0, 1012, -18008), (x0 + 10, eave, -17910))

path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "custom/m_kragen/geometry.obj")
with open(path, "w") as f:
    f.write("# Made by geometry.py\n" + "\n".join(out) + "\n")
