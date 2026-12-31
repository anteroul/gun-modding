# GUN file formats

Reverse-engineered from the Steam PC release of GUN (Neversoft, 2005; Steam
app 2610). All integers are little-endian. Every claim here is checked by the
test suite against the full game data (`cargo test --release -- --ignored`
with `GUN_DIR` set).

## Checksums (QB keys)

Every name in the engine (globals, script names, struct keys, file ids,
archive member names) is stored as a 32-bit checksum:

```
crc = 0xFFFFFFFF
for each byte b of name:
    b = lowercase(b); if b == '/' then b = '\'
    crc = table[(crc ^ b) & 0xFF] ^ (crc >> 8)     # standard CRC-32 table (0xEDB88320)
result = crc                                       # no final XOR
```

So `qbkey(x) == zlib.crc32(x.lower()) ^ 0xFFFFFFFF`. Examples:
`forward = 0x186ed079`, `.qb = 0xa7f505c4`, `last = 0xb524565f`.

## .dbg symbol files

Plain text, one per compiled script, both loose and inside
`data/pakhi/dbg.pak.xbx`:

```
[LineNumbers]
[Checksums]
0x186ed079 forward
```

Together they name about 101,000 checksums (`gun symbols`). Archive member
paths and `c:\gun\data\<path>.qb` file ids add the rest.

## PAK / PAB archives (`*.pak.xbx`, `*.pab.xbx`)

An entry table followed by file data. With a `.pab`, the `.pak` holds
everything before the first file's data and the `.pab` holds the rest.
Offsets are relative to the two files concatenated.

| offset | size | field |
|-------:|-----:|-------|
| 0x00 | 4 | type: `qbkey(extension)`, e.g. `.qb`, `.tex`, `.img`, `.ska`. `qbkey("last")` ends the table |
| 0x04 | 4 | data offset, relative to the start of **this entry** |
| 0x08 | 4 | data size (4 for the `last` entry) |
| 0x0C | 4 | usually `qbkey(relative path)` |
| 0x10 | 4 | often `qbkey(archive base name)`, else 0 |
| 0x14 | 4 | usually `qbkey("c:\gun\data\" + path)`, or 0 |
| 0x18 | 4 | unknown, mostly 0 |
| 0x1C | 4 | flags; `0x20` = a 160-byte NUL-padded path follows the entry |

Data starts at `align_up(table_end + 1, 0x80)`. Files are packed back to back
in table order, each aligned to 0x80 and zero padded. The `last` entry points
at a trailer: `AB AB AB AB`, 12 zero bytes, then `AB` to the 128-byte
boundary. A few archives have leftover garbage between the table and the
first file; the tools preserve it.

The checksum fields aren't fully understood, so `gun pak extract` saves them
verbatim in `pak.manifest`. `gun pak build` recomputes only offsets and
sizes. All 1086 archives rebuild byte-identically.

The 226 `sounds*/pak/*_sfx.pak.xbx` files share the extension but are a
different (audio bank) format.

## QB files (`*.qb.xbx`)

Compiled QScript. Header (28 bytes): `u32 0`, `u32 file size`, then the magic
`1c 08 02 04 10 04 08 0c 0c 08 02 04 14 02 04 0c 10 10 0c 00`.

### Value types

| id | type | stored |
|---:|------|--------|
| 0x01 | int | inline |
| 0x02 | float | inline |
| 0x03 | string | offset -> NUL-terminated, padded to 4 |
| 0x04 | local string | as string (`'...'` in source) |
| 0x05 | pair | offset -> `u32 0x100, f32, f32` |
| 0x06 | vector | offset -> `u32 0x100, f32, f32, f32` |
| 0x07 | script | offset -> script header |
| 0x0A | struct | offset -> struct |
| 0x0C | array | offset -> array |
| 0x0D | checksum | inline |

All data is laid out in order right after the item that points to it, so a
sequential writer reproduces the files exactly. Offsets are absolute in the
file (relative to the struct start for structs embedded in bytecode).

### Root items (20 bytes each, until EOF)

`u32 (type << 16) | 0x0400`, `u32 name`, `u32 file id`, `u32 value or offset`,
`u32 next (always 0)`. The file id is `qbkey("c:\gun\data\" + path)` with
`.xbx` removed, e.g. `c:\gun\data\scripts\gun_params.qb`.

### Struct

`u32 0x00010000`, `u32 offset of first item (0 = empty)`, then items:
`u32 (type << 9) | 0x100`, `u32 key (0 = unnamed value)`, `u32 value or
offset`, `u32 next item offset (0 = last)`.

One struct item in `cas_skater_m` holds an uncompressed, line-numbered script
of type 7, with its byte length in bits 16-23 of the type word.

### Array

`u32 (elem type << 16) | 0x100`, `u32 count`, `u32 slot`:
- count 0: the slot is 0 (header type 0).
- count 1: the slot holds the value inline (int/float/checksum) or points
  straight at the element.
- count > 1: the slot points at the raw values (int/float/checksum) or at a
  list of element offsets. In string arrays the strings are packed
  back to back, and only the last one is padded.

### Script

`u32 crc`, `u32 size`, `u32 compressed size`, body, padded to 4. The body is
stored raw when the compressed size equals the size.

**Compression** is Okumura's LZSS (`lzss.c`): 4096-byte ring buffer, matches
of 3-18 bytes, flag byte LSB-first (1 = literal), match = `off_lo,
(off_hi << 4) | (len - 3)`, ring buffer **initialised to spaces** and writing
from position 4078. With the binary-tree encoder all 16,410 shipped bodies
recompress byte-identically.

**CRC** is `qbkey`-style (no final XOR) over the body's bytes, skipping every
newline token (0x01) and the final `endscript` (0x24).

### Script bytecode

| op | token | operand |
|---:|-------|---------|
| 01 | newline | |
| 02 | newline with line number | u32 |
| 03 04 | `{` `}` | |
| 05 06 | `[` `]` | |
| 07 08 09 | `=` `.` `,` | |
| 0A 0B 0C 0D | `-` `+` `/` `*` | |
| 0E 0F | `(` `)` | |
| 11 12 13 14 15 | `==` `<` `<=` `>` `>=` | |
| 16 | name | u32 checksum |
| 17 | int | i32 |
| 18 | hex int | u32 |
| 1A | float | f32 |
| 1B / 1C | string / local string | u32 length incl. NUL, bytes, NUL |
| 1E / 1F | vector / pair | 3 / 2 f32 |
| 20 21 22 | `begin` `repeat` `break` | |
| 24 | `endscript` | |
| 28 29 | `endif` `return` | |
| 2C | `<...>` (all args) | |
| 2D | `<name>`: followed by a 16 name token | |
| 2E | jump | u32, from end of operand |
| 2F 40 41 | `random`, `randomnorepeat`, `randompermute` | u32 n, n x u16 weight, n x u32 branch offset (each from the end of its own field) |
| 30 | `randomrange` | |
| 32 33 39 | `\|\|` `&&` `not` | |
| 3C 3D 3E 3F | `switch` `endswitch` `case` `default` | |
| 42 | `:` | |
| 47 48 | `if` `else` | u16, from the operand to just past the matching `else`/`endif` |
| 49 | short jump | u16, from the operand |
| 4A | precompiled struct | u16 size, pad to 4 (relative to body start), struct with relative offsets |

The jumps are implied by structure, and the compiler regenerates them:

- **switch**: every `case`/`default` is followed by `49` skipping to the
  next label (or `endswitch`). Every label after the first is preceded by
  `49` jumping to just past `endswitch`.
- **random**: every branch but the last ends with `2E` jumping to the end of
  the block. Branches may be empty, and newlines may sit between the header
  and the first branch.

## Text syntax (gun-modding)

```
#fileid #"c:\gun\data\scripts\gun_params.qb"
walk_speed = 120
color = (1.0, 0.5, 0.0)
params = { name = "x"  flag  list = [ 1 2 3 ] }
script Enter_Thing
    if GotParam task_params
        <interest>=(<task_params>.interest)
    endif
    x = random(@ 1 @*3 2)
endscript
```

- Names: bare identifiers, `#"any text"`, or `#0x1234abcd` (unknown).
- Strings are raw Latin-1 with no escapes. `#s"hex"` / `#l"hex"` are the
  fallback for strings containing quotes or control characters.
- Floats always have a `.` or exponent; `#f0x...` gives exact bits.
- In scripts every newline is a token. `{ }` builds a struct from tokens and
  `#{ }` is a precompiled struct; the shipped scripts use both.
- `@*N` sets a random branch's weight.
- Comments: `//` or `;` to end of line.
- Mod patch files only: `name = #merge { ... }` updates fields of an
  existing struct instead of replacing it, and `name = #append [ ... ]` adds
  to the end of an existing array.

## Missions

`CreateMissionMap` (`0x534450`) walks every entry of `missionlinks` at
startup and opens `missionshi/<folder>/<name>.pak.xbx` (or `missionslo`) to
get its size; `mission_sizes_xbx` isn't consulted there. `<name>` is the
entry's `name` field, lowercased, and `<folder>` is the same cut at `_intro`.
Names with `.cut` are skipped. So a new folder plus a new `missionlinks` entry
is a new mission.

From the name the game also derives:

- `<name>_text.pak.xbx`, loaded separately, with the mission's texts
- `<name>_NodeArray`, with `_SortedNames` (ordered by checksum) and
  `_SortedIndices` for finding nodes by name
- `<name>_INIT` and `<name>_DEINIT`, run on load, unload and restart
- `<name>_Checkpoints`: `EndRestartMission` (`0x535360`) reads this global
  directly, and crashes if it doesn't exist
- `<name>_RegisterMissionOrders`, if it exists

In the main archive the node array has type `.nqb` and the scripts `.sqb`.
Field 0x10 is `qbkey("mission")` in every mission archive looked at. Field
0x14 is `qbkey("c:\gun\data\" + path)` *with* `.xbx`. Character models are
also in this archive: creating a character whose model isn't there crashes at
`0x4c2740`.

Animations (`.ska`) are there too. The id of one is `qbkey` of its name (the
`descchecksum` in `allanims.q`) plus that of the skeleton (`gun` for people)
plus field 0x10. An `assets:` line can copy them; run the `animload_` script
that lists them before use, or the character stands in a stiff rest pose.

`m_s_master`, the free roam, is loaded next to another mission, and there field
0x10 is `qbkey("m_s_master")`. Its models have ids made with that. Its `_INIT`
isn't run then; `mastersidemissioninit` starts its scripts.

An array with a variable in it, like `[ <ped> ]`, hangs the game when the script
gets there. Pass a whole array as the parameter instead.

A custom mission's checkpoint moves the player to its `restartnode` only on a
restart. When one stage follows another, the script has to do it, and load the
other zone first: `BeginUnloadUnlinkedZones`, `EndUnloadUnlinkedZones`,
`StartPakLoad` and `FinishPendingZoneLoads`.

`<ped>:die` takes a person away without a body. For one to be shot in a scene,
the shooter needs a faction that has the other's as an enemy, and then
`Behavior_AutoFire`.

`GetUnlockedMissions` (`0x51fbf0`) walks `side_mission_information` and looks
up each mission in the save's own table. It crashes on one that isn't there, so
a new mission can't be in that struct.

There are 256 global flags, all in every save. The game uses numbers up to 123.
`ALL_GAME_COMPLETED` (116) stays set when the story is played again.

Type `0xa7dea591` is a table for finding nodes by prefix. It starts with the
checksum of its node array's name, the number of entries and 12-byte entries
sorted by the prefix's checksum. Loading it adds it to a list (`0x74a9d0`);
unloading the node array of that name removes it. A table for an array that
never loads stays on the list, and the next `kill prefix=` crashes at `0x4881b8`.

When the player enters a trigger volume in the mission's geometry, the game
looks up the volume's node and reads its `triggerscript`. Without a node it
crashes at `0x41e593`; without a `triggerscript` nothing happens. A custom
mission that borrows its geometry with `assets_from` therefore gets a bare node
for each of the donor's volumes.

### Cutscenes

`missionlinks` entries of type `cut` play `cutscenes\<name>.cut`, whose archives
are in `cutsceneshi/<name>/xbx/` (or `cutsceneslo`). From the name the game makes
those of `<name>_cifstruct`, `<name>_cam_paks`, `<name>_subtitles` and
`<archive>_startup`. Each archive has to be in `pak_sizes_xbx`, by the checksum of
its name: for one that isn't, the game crashes at `0x41d910`.

`play_mission_cutscene` is for the story. `ChangeMission` makes the cutscene the
save's main mission, and drops the `stage` when it goes back to a side mission,
which then starts over.

### Navigation mesh

People and horses find their way on `Z_NavMesh.nav`, in
`zoneshi/global/global.pak.xbx`. The first four numbers (u32) are among others
the offsets of its parts:

| Offset | Count | Contents |
|---|---|---|
| 32 | 8709 | vertices, 16 bytes: 3 f32 and 4 more bytes |
| 139376 | 11101 | centers of the triangles, 16 bytes |
| 316992 | 11101 | 8 u16; the last three are the neighbours, 60666 for none |
| 494608 | 11101 | triangles, 3 u16 |

The `cell_id` of a node is the number of the triangle it stands on. A waypoint on
land without the right one crashes the game at `0x5c120a` when someone looks for
the way there. The mesh isn't always at the height of the ground: on the slope
north of Empire it is up to 400 units above it.

### Fixed weapons

A cannon is two nodes: the `gameobject`, and an `areanode` of type `fixed_weapon`
in the same place whose `links` has the first one's number. Without the link
the game crashes at `0x413b6d` when someone takes it. Colton can use it from 80
units away, unless someone else has. Allies do take one that is near.

A Gatling gun works on a moving wagon. After `Wagon_Setup`, lock the gun to the
wagon with `obj_locktoobject` (offset `(0.0, 15.0, -30.0)`), then put Colton on
it with `LaunchEvent type=attachtofixedweapon target=hero data={
fixed_weapon_area_node=<area node> }`. He follows the gun object, not the area
node. The action key makes him get off and stay behind. To stop that, take away
the tag it looks for, `hero:removetags [ fixed_weapon_obj ]`; to let him off,
`hero:settags fixed_weapon_obj=<gun>` and then `LaunchEvent type=ForceRelease
target=hero`.

### Trains and mission sounds

The train cars (`class = train`, `profile = TrainCar_*`) and other vehicles have
a script of their own, a named `.mqb` entry in the mission's archive. Creating
one without it crashes the game, so the tool copies those along with
`assets_from`. The nodes of a train are joined with `Train_LinkTrain` and follow
waypoints with `obj_followpath`; `Train_RunUp` moves the whole train to the
start of its way at once. The part you can stand on is a separate object, `<node
name>_box`. In its space +x is to the left and +z forward. The hero rides along
by himself. Other people don't: `obj_locktoobject` them to the box, after
`navigation_pauseverticalmovement` and `navigation_settraversal`.

The collision of a car is the `0x6290993b` entry after its `.mdl`, in the format
of `.col` below, with y along the car. Faces with the flags `0x108c` are walls
that aren't drawn. The flatcars have them on both sides and across one end (the
front of `Flatbed_A`, the rear of `Flatbed_B`), higher than their load. They only
stop the hero from the outside: he can fall off the sides, but he can't get onto
a `Flatbed_B` from the car behind it. `open_ends` removes the ones across the
end. `link_dist` in the profile of a car (`profile_train.q`) is how far its
coupling sticks out. With the game's 65 there's a gap between flatcars that he
falls into, with 55 there is none.

A mission's own sounds are in `sounds*/pak/<name>_sfx.pak.xbx`. What is where in
that file is in two globals, `<name>_sfx_addresses_xbx` (offset, size and
checksum of each) and `<name>_sfx_size_xbx`, in a `.qb` entry of the mission's
`_intro` archive or its main one. `sounds_from` copies both under the new name.

`IsAlive name=x` is true for as long as the object exists, body included.
`Ai_IsDead` is the one that asks about health.

### Mission geometry

Written by `crates/gunfmt/src/geometry.rs`. `.tex` has the textures, `.geom`
the scene (its `pak_b` is the `.tex`) and `.col` the collision (its `pak_b` is
the `.geom`, as is that of the `.nqb`). Objects are found by the checksum of
their node's name. Coordinates are absolute.

`.geom` is laid out like a `.skin`, described below, with these differences.
Offsets in the scene count from 8 bytes past its start:

| Offset | Type | Meaning |
|---|---|---|
| `0x48`, `0x58` | 4 f32 | bounding box |
| `0x84` | u32 | number of objects |
| `0x88` | u32 | offset of the objects, `0x30` bytes each, name at 4 |
| `0x8c` | u32 | offset of their boxes, `0x68` each: min at `0x18`, max at `0x28`, number of meshes at `0x44` |
| `0x98` | u32 | offset of the meshes, `0xb0` each |

The offsets of a mesh's indices and vertices also count from there, and a
12-byte header comes before the vertices. These have no bones: position, normal
(3 f32 each), packed tangent, color and texture coordinates, 40 bytes.

In the low-detail folders a mesh is `0xac` bytes, without the field at `0x3c`, and
a vertex is 36, without the tangent. Some stock scenes have a longer header: the
u32 after the scene's `0xbabeface` says by how much.

`.col` starts with u32s: version 10, number of objects, vertices, faces with u16
indices, faces with u8 indices, vertices stored as floats, vertices stored as
u16, 3 zeros, 2 unknown (1 works). A bounding box follows at `0x30`, then the objects at `0x50`, 64
bytes each:

| Offset | Type | Meaning |
|---|---|---|
| 0 | u32 | name |
| 6 | u16 | number of vertices |
| 8 | u16 | number of faces |
| 10 | u8 | 1: vertex indices are u8 |
| 11 | u8 | 1: positions are u16, in 1/16 units from the box's corner |
| 12 | u32 | offset of the faces |
| 16 | 8 f32 | bounding box |
| 48 | u32 | offset of the vertices |
| 52 | u32 | offset of the root of its tree |
| 56 | u32 | first vertex |

Then come all vertices, a brightness byte for each, and from the next multiple
of 4 the faces: u16 flags (`mFD_...` in `skutils.q`; `0x2000` takes no bullet
holes or scorch marks), u16 terrain, 3 indices. With u8 indices a byte
follows, for 8 bytes in all; with u16 it's 10, and after all faces come as many
bytes as there are of those. From the next multiple of 4 are the size of the trees in
bytes, their 8-byte nodes and lists of u16 face numbers. A leaf is u16 3, u16
number of faces, u32 first list entry; one leaf per object is enough.

## Character models

Read by `crates/gunfmt/src/model.rs` and `character.rs`. The full-detail models
are in the archives of `playerhi`, `missionshi`, `ZonesHi` and `cutsceneshi`;
the `*lo` folders have simpler copies.

### Finding a model

Scripts name a mesh by path, e.g. `models/peds/Ped_Crude/Ped_Crude.skin`. In
the archive table its `name_a` is `qbkey(path) + pak_a`, so
`qbkey(path) = name_a - pak_a` (32 bits, wrapping). The `pak_b` of a `.skin`
entry is the `name_a` of its texture dictionary (`.stex`) in the same archive.

`Appearance_*` in `scripts\appearance_ped.qb` lists a character's parts. Each
key (`ped_body`, `ped_m_hats`...) is also the name of an array in
`cas_ped_m.qb`, `cas_ped_f.qb` or `game\cas_skater_m.qb`. `desc_id` picks an
entry of the array; `randomized_desc_id` picks any that isn't `no_random`. An
entry has a `mesh` and sometimes a `tex`, a dictionary that replaces the mesh's
own textures.

### .skin

Offsets are in bytes. The file starts with its size and `0xcabaaafa` filler up
to `0x20`.

| Offset | Type | Meaning |
|---|---|---|
| `0x22` | u16 | number of materials |
| `0x24` | u32 | offset of the scene, counted from `0x20` |
| `0x30` | | materials, `0x120` bytes each |

Material:

| Offset | Type | Meaning |
|---|---|---|
| `0x00` | u32 | checksum, used by the meshes |
| `0x08` | u32 | number of passes, 1-4 |
| `0x0c` | u32 | flags; `0x100` is see-through |
| `0x40` | 4 u32 | texture checksum of each pass; the first is the base texture |
| `0x50` | 4 x 4 f32 | color of each pass; 0.5 leaves the texture unchanged |
| `0x90` | 4 u32 | blend mode of each pass; 0 is opaque, 5 is alpha |

The scene starts with `0xbabeface`. Its bounding box is at `0x50`, the number
of meshes at `0x128` and the meshes at `0x160`, `0xb0` bytes each:

| Offset | Type | Meaning |
|---|---|---|
| `0x04` | 4 f32 | center and radius |
| `0x14` | u32 | material checksum |
| `0x18` | u16 | vertex size: 44, 52, 60 or 68 |
| `0x26` | u16 | number of vertices |
| `0x28` | u32 | number of indices |
| `0x5c` | u32 | offset of the indices, counted from scene + `0x10` |
| `0x7c` | u32 | offset of the vertices, counted from scene + `0x1c` |
| `0x88` | u32 | size of the vertices |

In the lower level of detail a mesh is only `0xac` bytes, and the offset of its
vertices is at `0x78`.

Indices are u16 and form one triangle strip. Vertices are in the bind pose, Y
up:

| Offset | Type | Meaning |
|---|---|---|
| 0 | 3 f32 | position |
| 12 | 2 i16 | weights of the first two bones, `0x7fff` = 1.0; the third bone has the rest |
| 16 | 4 u16 | bones |
| 24 | u32 | normal, signed 11:11:10 bits |
| 28 | u32 | probably the tangent, packed the same way |
| 32 | 4 u8 | color, BGRA; `0x80` leaves the texture unchanged |
| 36 | 2 f32 each | one to four sets of texture coordinates |

### .stex

`0xfacecaa2`, then the number of textures (u16 at 6) and the offset of the
table (u32 at 8). An entry is 40 bytes:

| Offset | Type | Meaning |
|---|---|---|
| 4 | u32 | checksum |
| 8 | 2 u16 | width, height |
| 16 | u8 | number of mip levels |
| 17 | u8 | bits per pixel, for uncompressed textures |
| 19 | u8 | 1 is DXT1, 5 is DXT5, 0 is uncompressed |
| 24 | u32 | offset of its 20-byte header. The headers follow the table, and u32 12 of the file is their end |
| 28 | u32 | offset of the palette, for 8 bits per pixel |
| 36 | u32 | offset of the pixels |

Palettes and 32-bit pixels are BGRA. Uncompressed textures are in Morton order,
as on the Xbox.

## Gun.exe

PE32, image base `0x400000`, linked 2005-10-24, packed with **PECompact 2**.
The file has `.text` (compressed, entropy 8.0; its virtual size also covers
`.data`/`.bss`) and `.rsrc`. The entry point is `mov eax, 0x872a60; jmp eax`
into a stub inside `.rsrc`. The stub decompresses `.text` in place, fills the
IAT and ends with `jmp eax` to the original entry point (file offset
`0x1066f5`).

- **OEP** `0x6598f9`: MSVC `WinMainCRTStartup`.
- **Imports**: the original descriptor table is intact at RVA `0x2aa63c`
  (11 DLLs, IAT at `0x67b000`), but the stub overwrites the name thunks.
  `gun exe unpack` patches the stub's final jump into `jmp $`, runs the exe
  under Wine, reads the paused process, maps each IAT address back to a name
  through the loaded DLLs' export tables (following forwarders), and writes a
  PE with a new `.idata` section. The result is reproducible byte for byte.
- **Settings** live in `HKCU\Software\Activision\Gun\Settings`.
  `Resolution` is a `"%dx%d"` string, parsed into width `0x6b759c` and height
  `0x6b75a0`.
- **Native script functions** are registered from a table of (name string,
  function) pairs, e.g. `GetPossibleScreenResolutions` → `0x519460`.

### Resolutions

`GetPossibleScreenResolutions` builds a list object (`0x66a8d0`). It
enumerates `IDirect3D9::EnumAdapterModes` for `D3DFMT_X8R8G8B8`, keeps
distinct width×height pairs of at least 640×480, and sorts them. The menu
then keeps only the entries for which `0x66ab50` returns true. That function
is a hardcoded whitelist of 640×480, 800×600, 1024×768, 1280×960, 1280×1024
and 1600×1200. `SetScreenResolutionToGame` (`0x519340`) maps the menu index
back through the same filter, so making `0x66ab50` return 1 is enough.

### Window / device

- `D3DPRESENT_PARAMETERS` is a global at `0x7bf6ac`, filled at `0x4e62a1`.
  `Windowed` (`0x7bf6cc`) is always written as 0 by `mov [..], ebx`, and
  `edx` holds 1 at that point.
- The window helper `0x669a60(class, title, hinst, x, y, w, h, fullscreen)`
  already has a windowed branch: style `WS_POPUP|WS_CAPTION|WS_SYSMENU`, sized
  with `AdjustWindowRectEx`. The startup code (`0x505475`) always passes
  `fullscreen = 1`.
- `SetWindowPos(hwnd, 0, 0, 0, w, h, ..)` is called at startup (`0x5054dd`)
  and after device creation (`0x4e696b`). The `windowed` patch routes both
  through a code cave at `0x634100` (unused int3 padding) that grows w×h by
  the window frame first. Source: [window_size_cave.asm](../patch/window_size_cave.asm).
- The window procedure (`0x5044b0`) minimizes the window on `WM_ACTIVATE`
  (inactive) and maximizes it on activation. A `ShowWindow(SW_MAXIMIZE)` also
  follows device creation. All of these are retargeted for windowed mode.

### Gameplay cursor

Mouse input comes from DirectInput 8 (created through `CoCreateInstance`,
mouse in `DISCL_NONEXCLUSIVE|DISCL_FOREGROUND`), so the system cursor stays
free. Each gameplay frame (the branch at `0x4c09e7`, skipped while the flag
at `0x817f50` is set) the game calls `SetCursorPos(w/2, h/2)` using the render
size from `0x7bf9d8`/`0x7bf9dc`, in screen coordinates. The `cursor-lock`
patch replaces that sequence (`0x4c0c71`, 28 bytes) with a call to a cave at
`0x634180` that warps to the client centre via `GetClientRect` +
`ClientToScreen`. Source: [cursor_center_cave.asm](../patch/cursor_center_cave.asm).
The device-switch code at `0x66e230` already centres correctly.

### Input and menu bindings

The input manager is at `[0x8490a0]`. Up to 10 pads are polled into
`DIJOYSTATE2` blocks at `+0x4f8` (0x110 bytes each; `+0x4ec` holds one
"connected" byte per slot). The pad scan (`0x66f330`) only opens the pad whose
instance GUID matches the one saved under `Controls\Gamepads`, unless its
argument is 1, which assigns any pad to a free slot.

Bindings live in action sets, evaluated into an Xbox pad state by `0x66d380`:
gameplay `[0x845f28]`, menus `[0x845538]` (active while `0x817f50` is set),
text entry `[0x845f18]`. `0x66fd70(action, slot, device, code)` binds one
input, with six slots per action. All are filled by `0x5f9280`.

- Actions: `4` A, `5` B, `6` X, `7` Y, `0xc` Start, `0x18`-`0x1b` D-pad
  up/down/left/right.
- Devices: `1` keyboard (code = DirectInput scan code), `2` mouse, `3` first pad.
- Pad codes: `1`/`2` X axis right/left, `3`/`4` Y axis down/up, `0x11`-`0x14`
  POV right/left/down/up, `0x15 + n` button n.

The stock menu set has Enter/Esc/arrows, pad buttons 0 and 1 and the POV hat,
but no stick. The `menu-gamepad` patch adds the rest
([menu_bindings_cave.asm](../patch/menu_bindings_cave.asm)) and wraps the pad
scan ([pad_fallback_cave.asm](../patch/pad_fallback_cave.asm)).
