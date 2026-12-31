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
applied first; a mod can be nothing but such a list. If two mods replace the same script or global, `gun mod apply`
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

`textures: m_empire_bank z_lvwest 0x0e38ed4a` copies textures into a custom mission
(first name) from a stock mission or a zone (second name), for the scenery in its
`geometry.obj`. That can otherwise only use those of its `assets_from`. It works for
a stock mission too, if the mod adds scenery to it with `missions/<id>/geometry.obj`.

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

New missions go in a mod too: who stands where, what happens, new scenery. See
[mods/custom-missions](mods/custom-missions/README.md).

## The mods in this repository

| Mod | What it does |
|---|---|
| [complete](mods/complete/README.md) | Afterword, minigames, poker and the buffalo hunt in one go |
| [afterword](mods/afterword/README.md) | New missions, strangers and a gunsmith after 100% |
| [poker](mods/poker/README.md) | Poker for money, whenever you like |
| [buffalo-hunt](mods/buffalo-hunt/README.md) | A side mission Neversoft cut, restored |
| [minigames](mods/minigames/README.md) | Bear Hunt, Hollister's Dynamite Run, Showdown in Dodge and Kragen's Stronghold |
| [cut-weapons](mods/cut-weapons/README.md) | Three weapons the game never hands out |
| [cutscene-menu](mods/cutscene-menu/README.md) | Five cutscenes the game never plays |
| [greenlight-intro](mods/greenlight-intro/README.md) | An early opening scene, restored |
| [noclip](mods/noclip/README.md) | Fly through walls |
| [debug-menu](mods/debug-menu/README.md) | Neversoft's leftover debug menu |
| [custom-missions](mods/custom-missions/README.md) | The loader custom missions run on, and how to make one |
| [example-mission](mods/example-mission/README.md) | The smallest custom mission, to copy |
| [fast-gunslinger](mods/fast-gunslinger/README.md) | The smallest mod, as an example |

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
