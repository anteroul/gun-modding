# CLAUDE.md

## Game install

GUN (Steam, run under Proton) is installed at:

```
/home/valiant/.local/share/Steam/steamapps/common/GUN
```

The `gun` CLI falls back to this path when neither `--game-dir` nor `GUN_DIR`
is given. The game-data tests do not have that fallback: they read `GUN_DIR`
directly and quietly pass if it is missing. Set it whenever you run them:

```sh
GUN_DIR=/home/valiant/.local/share/Steam/steamapps/common/GUN \
  cargo test --release -- --ignored
```

`gun exe install` backs up the original exe to
`GUN/.gun-modding-backup/exe/` before it overwrites anything. Leave that
directory alone.
