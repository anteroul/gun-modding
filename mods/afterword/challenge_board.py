"""The challenge board in the town square of Empire: posts, planks, a little roof and three
posters. outhouse.py writes it into free roam's geometry.obj."""

# The planks are the outhouse's, the poster is the game's own.
PLANKS, ROOF, POSTER = "0x7318556a", "0x6657a01e", "0x4bc2dbd6"
WOOD, DARK_WOOD, PAPER = (0.6, 0.57, 0.52), (0.38, 0.34, 0.3), (0.62, 0.6, 0.55)

# Against the south side of the fence, facing the street.
AT, YAW = (3700.0, -83.0, -2214.0), 0.0

# Half the width, and where the planks start and end.
W, LOW, HIGH = 48, 30, 86


def box(g, x0, x1, y0, y1, z0, z1, tint):
    a, b, c, d = (x0, z1), (x1, z1), (x1, z0), (x0, z0)
    for (p, q), light in (((a, b), 1.0), ((b, c), 0.75), ((c, d), 0.6), ((d, a), 0.75)):
        g.quad([(p[0], y0, p[1]), (q[0], y0, q[1]), (q[0], y1, q[1]), (p[0], y1, p[1])], tint, light)
    g.quad([(x0, y1, z1), (x1, y1, z1), (x1, y1, z0), (x0, y1, z0)], tint, 1.1, uv=[(0, 0), (0.2, 0), (0.2, 0.2), (0, 0.2)])


def add(g):
    g.place("afterword_board", AT, YAW)
    g.obj("wood", PLANKS)
    for x in (-W - 6, W):
        box(g, x, x + 6, -8, HIGH + 12, -3, 3, DARK_WOOD)
    box(g, -W, W, LOW, HIGH, -1.5, 1.5, WOOD)
    g.quad([(-W, LOW, -1.5), (W, LOW, -1.5), (W, LOW, 1.5), (-W, LOW, 1.5)], DARK_WOOD, 0.5)
    g.obj("roof", ROOF)
    x, ridge, eave, d = W + 12, HIGH + 24, HIGH + 11, 14
    for side, light in ((1, 1.0), (-1, 0.7)):
        top = [(-x * side, eave, d * side), (x * side, eave, d * side), (x * side, ridge, 0), (-x * side, ridge, 0)]
        uv = [(0, 0.4), (1, 0.4), (1, 0), (0, 0)]
        g.quad(top, (0.55, 0.55, 0.58), light, uv=uv)
        g.quad([(p, q - 1, r) for p, q, r in top][::-1], DARK_WOOD, 0.6, uv=uv)
    g.obj("posters", POSTER)
    for x, y, tilt, light in ((-31, 43, 1.0, 1.0), (0, 45, -0.8, 0.95), (31, 42, 0.6, 1.05)):
        w, h = 13, 32
        corners = [(x - w, y - tilt, 1.9), (x + w, y + tilt, 1.9), (x + w - tilt, y + h + tilt, 1.9), (x - w - tilt, y + h - tilt, 1.9)]
        g.quad(corners, PAPER, light, uv=[(0, 0), (1, 0), (1, 1), (0, 1)])
