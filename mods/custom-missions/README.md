# Custom missions

The loader for custom missions. It adds a **CUSTOM MISSIONS** entry to the main
menu, and with `mods/debug-menu` also a list in the pause menu under OPTIONS >
GUN > MISSIONS > CUSTOM. The missions come from other mods, and any number of
them can be installed together.

`mods/example-mission` is the smallest one that works. Copy it to start your
own.

## Make a mission

A mission is a folder `custom/<name>/` in a mod with `requires:
custom-missions`. The name must be new to the game, start with `m_`, and only
use a-z, 0-9 and _.

| file | what's in it |
|------|--------------|
| `mission.q` | `mission = { ... }`: title, briefing, zone, time of day, loadout |
| `nodes.q` | `nodes = [ ... ]`: who stands where |
| `scripts.q` | `<name>_checkpoints` and the scripts they run |
| `text.q` | objective texts (optional) |
| `orders.q` | AI orders (optional) |
| `geometry.obj` | new scenery (optional) |

Fields of `mission` that the tool or the loader adds to the game's own:

- `assets_from = "m_test"`: copy the character models, textures and geometry
  of that stock mission from your own game files. **The game crashes when a
  mission creates a character whose model it doesn't have**, so pick one that
  has the characters you use. An `assets:` line in `mod.txt` can add more from
  elsewhere.
- `sounds_from = "m_st"`: also use the sounds that only that mission has.
- `open_ends = [ #0xff3f7bbe ]`: take away the invisible walls across the ends
  of these train cars from `assets_from`. The flatcars have them, and they keep
  you from walking along a train. The number is the id of the car's collision,
  the entry after its `.mdl` in `gun pak list`.
- `unlisted`: leave the mission out of the CUSTOM MISSIONS menu, for one that
  something else in the mod starts.
- `menu_text`, `menu_hilite`: a shorter title for the menus, and the width of
  its highlight.
- `custom_stats`, `custom_items`: the hero's stats and weapons.

`geometry.obj` is a Wavefront file in the game's own coordinates (inches, Y up).
It replaces the scenery that comes with `assets_from`, but uses its textures. A
`textures:` line in `mod.txt` can add more from elsewhere:

- each `o` is an object, and needs a node of the same name with
  `class = levelgeometry` and `collisionmode = Geometry`
- `usemtl 0x2f61508a` draws faces with that texture; one per object
- `usemtl collision` faces are solid but not drawn. An object without any is
  solid where it's drawn. At most 255 solid corners per object
- `v x y z r g b` colors a corner. The game doesn't light scenery, so shading
  has to be in these colors
- `o name unmarked` keeps bullet holes, blood and scorch marks off an object. One
  explosion paints something as small as an outhouse black

A geometry.obj in `missions/<id>/` of a mod adds to the scenery of that stock
mission and replaces nothing. `missions/m_s_master` is free roam. The format and the
nodes are the same, and so is `textures:`.

Each entry of `<name>_checkpoints` is a stage. Its `run` script plays it, and
when that returns the next stage starts. Dying restarts the current stage. These
help in run scripts:

| script | what it does |
|--------|--------------|
| `cm_objective text=...` | shows a new objective |
| `cm_ally name=...` | creates someone who fights alongside you and can't die |
| `cm_wave peds=...` | creates a group that attacks, and waits until they're dead; `leader=` one of them gets `leader_health` (800) |
| `cm_complete` | wins the mission; an `on_complete` script in its `missionlinks` entry runs instead of the main menu. Does nothing if the hero is dying |

Custom missions use a throwaway hero and can't be saved. Starting one from the
pause menu leaves the current game, so it asks first.
