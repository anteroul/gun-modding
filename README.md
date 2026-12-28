# GUN Modding Tools

![GUN Modding](docs/banner.png)

Modding tools for **GUN** (Neversoft, 2005; Steam PC release).

*This is an unofficial fan project, not affiliated with or endorsed by
Activision or Neversoft. GUN, its logo and its artwork belong to their
respective owners.*

Most of GUN's gameplay is written in Neversoft's QScript: weapons, missions,
AI behaviours, menus, player tuning. The game ships it compiled. These tools
turn every compiled script back into readable source, compile it again, and
install mods safely.

- **Decompiler/compiler** for `.qb.xbx` scripts. Every one of the game's 1,790
  script files (16,410 scripts) round-trips byte-identically, and the one
  source file Neversoft shipped (`fam_scripts.q`) compiles to exactly their
  binary.
- **PAK/PAB archives**: list, extract, rebuild (all 1,086 rebuild
  byte-identically).
- **Names**: the game's own `.dbg` files supply about 100,000 symbol names,
  so decompiled scripts read like the originals.
- **Mods**: small patch files, applied to every copy of a script (loose,
  hi/lo detail, language variants), with backups and one-command restore.

Format notes: [docs/formats.md](docs/formats.md).

## Build

```sh
nix-shell          # or any Rust toolchain >= 1.85
cargo build --release
# binary: target/release/gun
```

The game directory defaults to `~/.local/share/Steam/steamapps/common/GUN`.
Override it with `--game-dir` or `GUN_DIR`.

## Read the game's scripts

```sh
gun dump -o gun-scripts          # ~1,550 .q files, ~30 MB, takes ~1 s
grep -rn run_speed gun-scripts/
```

Copies that differ between archives (e.g. French/German/Italian/Spanish text)
go under `gun-scripts/_variants/<archive>/`. Add `--all` to include the
low-detail (`*lo`) folders.

Single files:

```sh
gun qb decompile data/scripts/gun_params.qb.xbx -o gun_params.q
gun qb compile gun_params.q -o gun_params.qb.xbx
gun pak list data/pakhi/qb.pak.xbx
gun pak extract data/pakhi/qb.pak.xbx -o qb/      # writes qb/pak.manifest
gun pak build qb/ -o qb.pak.xbx                   # also writes qb.pab.xbx
gun checksum run_speed                            # 0x........  run_speed
```

## Look at the characters

![gun-viewer: Colton on the left, the list of characters on the right](docs/gun-viewer.png)

```sh
nix-shell
cargo build --release -p gun-viewer   # needs Rust 1.95 or newer
target/release/gun-viewer             # or e.g. gun-viewer "jenny"
```

The list on the right has every character in the game files; the selected one
turns slowly on the left. Drag to turn it yourself, scroll to zoom, use the up
and down keys to go through the list. The game picks some characters' clothes
and faces at random: "Another look" picks again.

Characters stand with their arms out, which is how the models are stored;
animations aren't read. The scripts name 68 more characters whose models never
shipped; those are listed at the bottom. The viewer shows the original models
even while mods are installed, and never writes to the game.

## Make a mod

A mod is a folder of `.q` patch files laid out like the script paths:

```
mods/fast-gunslinger/
  mod.txt                  first line = description
  scripts/gun_params.q     patches scripts\gun_params.qb.xbx
```

A patch file holds only what it changes. Each global or script replaces the
one with the same name, and new names are added. To change a few fields of a
big struct, use `#merge`:

```
gunslingerwalkparameters = #merge {
    run_speed = 375
    max_health = { health (400.0, 800.0) }
}
```

Find what to change in the `gun dump` output, copy the definition into your
patch file, and edit it.

### Syntax highlighting in VS Code

`editors/vscode-qscript` is an extension that colours `.q` files. Package it
with [vsce](https://github.com/microsoft/vscode-vsce) and install it:

```sh
cd editors/vscode-qscript
npx @vscode/vsce package --skip-license   # on NixOS: nix-shell -p vsce --run 'vsce package --skip-license'
code --install-extension qscript-gun-0.1.0.vsix
```

To add to the end of an array, use `#append`:

```
some_list = #append [ another_entry ]
```

This also works for a mission's `_NodeArray`, to put new people and things in
it: the tool then sorts the lists that go with it again.

A mod that needs another one says so on a line in its `mod.txt`:
`requires: other-mod, third-mod`. Those are looked up in the same folder and
applied first. If two mods replace the same script or global, `gun mod apply`
warns and uses the later mod's.

Another optional line, `assets: m_s_hb debug 0xf434b04f`, copies a character
model and its textures into a mission (first name) from a stock mission, a
zone, an outfit of the hero, like `cowboy_male`, or a cutscene, like
`hoodoo_intro` (second name), in your own install. The first can be a stock
mission or a custom one from the same mod. A mission crashes if it creates a
character whose model it doesn't have. The number is the model's id in the
donor's archive, as `gun pak list` shows it. Heads from cutscenes move with a
face skeleton that people in the game don't have: write `0xdcb6e5e3:96` to tie
such a model to one bone, 96 being the head. `+5.33` after that moves it up by
that much, for a neck that is longer than the head's own.

`cutscene: my_scene bt_03` copies one of the game's cutscenes to a new name.
Patch files under `cutscenes/my_scene/` and `assets:` lines then change the
copy, and the original stays as it is. Give it a `missionlinks` entry of type
`cut` with the name `cutscenes\my_scene.cut`. The copy has no voices, only the
subtitles you write.

`stretch: ss_outro 5 CAM_0` makes a camera track of a cutscene last five times
as long. Set the `duration` in the cutscene's `_cifstruct` to match.

`folder: m_intro m` also puts a stock mission's archives, patched, in the
`missions` folder of another name. The game looks for `<x>_intro` in the folder
of the mission `<x>`.

`image: pausenew/inventory/inv_rifle_henry1860rep_152` packs a picture from
`data/images` with those the game loads at startup. Some that it doesn't use
are only loose files, and `LoadTexture` doesn't find those at that point.

`weapon: colt1855 rifle sharpshoot02` copies the Remington's first-person model to
the rifles under a new name, since a weapon can only show models of its own type.
Its model is then `weapons\FP_colt1855\FP_colt1855.skin`. The game also needs it in
`WeaponModelRifleLinks` and `weapon_sizes_xbx`.

### Custom missions

`mods/custom-missions` is the loader. It adds a **CUSTOM MISSIONS** entry to
the main menu, and with `mods/debug-menu` also a list in the pause menu under
OPTIONS > GUN > MISSIONS > CUSTOM. The missions come from other mods, and any
number of them can be installed together:

- `mods/example-mission`: the smallest one that works, one outlaw. Copy it to
  start your own.
- `mods/dodge-showdown`: three waves of the Red Hand gang in Dodge City.
- `mods/buffalo-hunt`: a side mission Neversoft cut, restored. A hunter in the
  Badlands wants 12 buffalo killed. The mission (`m_s_hb`) is still in the
  game's files, with recorded dialogue, but nothing could start it. The mod
  lists it and patches its script: the opening no longer waits for a trigger
  that never fires, objectives are shown, 13 buffalo that were stuck beside the
  railroad tunnel join the herd, and the hunter pays his $5. The
  hunter also gets the unused "Debug" old-timer's model instead of a Chinese
  townsman's.
- `mods/kragen`: Kragen's Stronghold, after a mission Neversoft cut that came
  back in the PSP version, Gun Showdown. Climb the mountain above Piper Lake on
  foot, fight through the Kragen boys and kill Joe Kragen for Hoodoo Brown. It
  is a new mission based on descriptions of that one, not a copy: nothing in it
  comes from the PSP game. Kragen has his own model, which the finished game
  only uses for the marshal in Empire. He holds out in the old mill behind a log
  wall and throws bundles of dynamite. The weapons are those of Law & Order.
  His one line was recorded for another Kragen, Matt, and is never played in the
  finished game.
  `geometry.py` in its folder makes the wall.
- `mods/hollister`: Hollister's Dynamite Run. He runs at you with dynamite
  strapped to him, over and over, from every street into the town square of
  Empire. Kill him as often as you can in five minutes. If he gets close he
  blows up and it doesn't count. Kills give ammunition, and every fifth fills
  the flask. Dying starts the five minutes again.

`mods/cutscene-menu` uses the loader too, for the five cutscenes that ship with
the game and never play. Pause during a game and pick OPTIONS > GUN >
CUTSCENES. "Hollister" is an earlier version of the dynamite scene, "Seth" is
the hero under his old name and look, "Soapy" is a rough cut of a ride with grey
stand-ins (the mod adds the recorded conversation, which the finished game moved
to the next mission), and "Test A" and "Test B" are developer tests. They end in
the main menu, so save first.

`mods/greenlight-intro` adds one more to that list, "Greenlight": an early
opening scene set in Las Vegas, New Mexico, as Empire City was first called. The
scene (`m_intro`) is still in the game's files, but the game looks for it in the
wrong folder and crashes. The west end of the town was removed later, so the mod
moves two of its four shots to streets that are still there.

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
It replaces the scenery that comes with `assets_from`, but uses its textures:

- each `o` is an object, and needs a node of the same name with
  `class = levelgeometry` and `collisionmode = Geometry`
- `usemtl 0x2f61508a` draws faces with that texture; one per object
- `usemtl collision` faces are solid but not drawn. An object without any is
  solid where it's drawn. At most 255 solid corners per object
- `v x y z r g b` colors a corner. The game doesn't light scenery, so shading
  has to be in these colors

Each entry of `<name>_checkpoints` is a stage. Its `run` script plays it, and
when that returns the next stage starts. Dying restarts the current stage.
These help in run scripts:

| script | what it does |
|--------|--------------|
| `cm_objective text=...` | shows a new objective |
| `cm_ally name=...` | creates someone who fights alongside you and can't die |
| `cm_wave peds=...` | creates a group that attacks, and waits until they're dead; `leader=` one of them gets `leader_health` (800) |
| `cm_complete` | wins the mission; an `on_complete` script in its `missionlinks` entry runs instead of the main menu |

Custom missions use a throwaway hero and can't be saved. Starting one from the
pause menu leaves the current game, so it asks first.

### Cut weapons

`mods/cut-weapons` gives Colton three weapons that are in the game's tables but
that nothing hands out: Joe Kragen's Rifle, an improved Colt Navy (45 damage
instead of 30, faster reload) and a wooden club. The Colt is renamed, as it had
the same name as the first one. The rifle was a Winchester with less range; it
now fires faster (0.35 s between shots instead of 0.6) and does 120 damage
instead of 100. They're added at the first checkpoint after you have the first
shotgun; pick them in the pause menu under SADDLEBAG > WEAPONS.

### Poker

`mods/poker` turns the poker tournaments into a game you can play for money
whenever you like. The card dealers in Dodge and Empire are both there from the
moment the first tournament would have opened. A buy-in gets you 100 chips: $10
in Dodge, $25 in Empire, and once the game is 100% complete there's a $100 table
in Empire too. Leave when you want and cash in the chips you have, rounded down
to whole dollars; clean out the table and that's five times the buy-in. Lose
them all and the money is gone. The tournaments no longer count towards 100%.

### Afterword

`mods/afterword` is for things to do after 100%. Strangers start them, and they
aren't on the map until you've met them:

- **The hunter** from `mods/buffalo-hunt` is out in the Badlands shooting at a
  buffalo, so listen for the shots. Help him and you go hunting as your own
  Colton, for $5.
- **Pat Denton** is back in front of the marshal's office in Dodge, and on the
  map from the start. He tells you about the Night Train, which carries the last
  of Magruder's gold to Empire. Start on the roof of the last car and
  fight your way to the strongbox before the train gets there. It is always
  played on Insane, with no checkpoints, and pays $25. There is whiskey on the
  second and the fourth flatcar.
- **Fights at Dawn** needs help once the train has been robbed. The gold was
  Captain Silas Holloway's, who now leads what is left of Magruder's men and
  blames Colton White for it. Pat Denton tells you, and the fort shows up on
  the map. Talk to Fights at Dawn in its yard to start Holloway's
  Crusade: cannon from the towers against three waves of riders, then canoes and
  keelboats on the river, and in the end the captain himself. Don't let the gate
  fall. Each part has a checkpoint. It is played on Insane and pays $25.
- **The gunsmith** stands outside his shop in Dodge, the one with the GUNSMITH
  sign. He sells two rifles and a third level of some upgrades:

  | Item | Price | |
  |---|---|---|
  | Henry 1860 | $300 | 16 light shots, very fast |
  | Colt revolving rifle 1855 | $400 | 6 heavy shots, slow to reload |
  | Pistol / rifle speed loader 3 | $150 / $200 | 30% quicker than level 2 |
  | 3rd extra health slot | $250 | one more swig in the flask |
  | 3rd extra dynamite slot | $150 | two more sticks |
  | Cavalry horse chow | $200 | a tougher horse |

  A third level needs the second one first. The rifles have no models of their
  own: the Henry looks like the Winchester, the Colt like the Remington.

The missions pay once per save. After that the mission is under AFTERWORD in the pause
menu, to play again for nothing.

Strangers show up when the story is finished and the game is 100% complete. Set
`afterword_needs_100` in `scripts/game/mission.q` to 0 to meet them any time in
free roam. What you've done is kept in spare flags of the normal save, which
still loads without the mod. You can't save during a stranger's mission.

The gunsmith's rifles are stored under the names of two rifles that the game has
but never hands out, `RIFLE_START` and `joe_kragen_rifle`. Without the mod they
turn into those. The second is also Kragen's rifle in `mods/cut-weapons`, so with
both mods installed that one is the Colt or Kragen's, whichever mod comes last.

The mod also fixes a bug of the game: people blown apart more than 60 feet away,
as Ned's Ferguson does, were left standing with their arms out.

### Noclip

`mods/noclip` lets Colton fly through walls and terrain. Tap reload (L3 on a
pad) three times quickly to start, on foot only. Then:

| Button | Keyboard default | Does |
|---|---|---|
| move | WASD | fly where the camera points |
| jump / crouch | Space / Left Shift | straight up / down |
| fire | left mouse | hold to fly four times faster |
| action | F | land; the fall does no damage |

The speeds are `noclip_speed` and `noclip_fast_speed` in the mod's
`core_play_control.q`. The shortcut is a debug one left in the game that killed
the horse you were riding; the mod replaces that.

## Install / remove mods

```sh
gun mod apply mods/fast-gunslinger --dry-run   # show what would change
gun mod apply mods/fast-gunslinger mods/other  # applied in order
gun mod status
gun mod restore                                # back to the original files
```

`apply` always starts from pristine files. Originals are copied to
`GUN/.gun-modding-backup/` before anything is written. `restore` puts them
back, and deletes the files that custom missions added. If Steam has replaced a file in the meantime (e.g. "Verify integrity"),
`restore` leaves that file alone.

## Exe patches: more resolutions, windowed mode

`Gun.exe` is packed (PECompact 2), so its code can't be patched on disk
directly. First make an unpacked copy, then patch and install that:

```sh
gun exe unpack -o Gun.unpacked.exe          # ~10 s; runs the game's own unpacker under Wine/Proton
gun exe patch Gun.unpacked.exe -o Gun.patched.exe   # all patch sets; or --set resolutions / windowed / cursor-lock / menu-gamepad
gun exe install Gun.patched.exe             # original backed up to GUN/.gun-modding-backup/exe/
gun exe restore                             # put the original back
gun exe patches Gun.patched.exe             # list patch sets and whether they're applied
```

| set | what it does |
|-----|--------------|
| `resolutions` | The options menu normally offers only 640×480, 800×600, 1024×768, 1280×960, 1280×1024 and 1600×1200. With the patch it lists every mode your display reports (≥ 640×480), including widescreen ones. |
| `windowed` | Runs in a window with a title bar whose client area is exactly the chosen resolution. The game no longer minimizes when it loses focus or maximizes when it regains it. A resolution change from the menu should resize the window (from the code; not yet tried in-game). |
| `cursor-lock` | During gameplay the game re-centres the cursor every frame at (width/2, height/2) in *screen* coordinates, which is only the window centre in fullscreen. This re-centres it on the window's client area instead, fixing aim drift in windowed mode. |
| `menu-gamepad` | A selects, B goes back, and the left stick and D-pad move in menus. Works with a pad the game reads itself and with Steam Input's keyboard layouts for GUN (A=Space, B=Left Alt, stick=WASD, D-pad=G/T/Q/E); those keys now work in menus on a keyboard too, so Space selects instead of acting as Start. Also uses any connected pad when the one saved in the registry is missing. Gameplay bindings are unchanged. |

**Using gamescope?** Pick a Gamepad layout in Steam's controller settings.
With a keyboard-style layout, the controller may work in the Steam overlay but
not in the game: Steam sends those keys to the desktop's display, not to
gamescope's.

`gun exe unpack` is Linux-only. It needs Proton from Steam (the newest one is
picked automatically, or pass `--wine`) and uses `steam-run` on NixOS. It
uses a scratch Wine prefix in `~/.cache/gun-modding/` and never touches the
game's own prefix. The game stops at its entry point before running any of
its own code, so no window opens.

The resolution is stored as a string in
`HKCU\Software\Activision\Gun\Settings\Resolution` (under Proton:
`compatdata/2610/pfx/user.reg`). The startup code parses it without checking
it against the whitelist, so editing it may work even without the patch.
That hasn't been tested.

## Tests

```sh
cargo test                                         # unit tests, mods on a made-up game folder
GUN_DIR=~/.local/share/Steam/steamapps/common/GUN \
  cargo test --release -- --ignored                # full-game round trips
```

The ignored tests check that every archive and script file rebuilds
byte-identically, that every script survives decompile → compile, that the
LZSS compressor matches all shipped bodies, and that `fam_scripts.q` compiles
to the shipped binary.

## Not done yet

- The unpacked exe (`gun exe unpack`) is a normal PE that Ghidra should
  load (not tried yet). Its native script function table (name/function
  pairs around `0x68c900`) would give a full list of script commands
  (`GotParam`, `Teleport`, ...).
- Textures (`.img`/`.tex`), models, animations and the audio banks
  (`sounds*/pak`) aren't decoded yet; the archive tools extract them as raw
  files.
