# Gun.exe code caves

Assembly sources for the code the `gun exe patch` sets add to Gun.exe. The
assembled bytes are embedded in `crates/gunfmt/src/pe.rs`, so rebuilding
these is only needed after editing them:

```sh
nasm -f bin window_size_cave.asm -o window_size_cave.bin
```

Then paste the bytes into the matching constant in `pe.rs`
(`WINDOW_SIZE_CAVE`, `CURSOR_CENTER_CAVE`). Each file's `org` is the address
the cave is placed at. Both caves live in unused int3 padding at
`0x634100`–`0x6341c1`.

| file | patch set |
|------|-----------|
| `window_size_cave.asm` | `windowed`: SetWindowPos wrapper that sizes the client area |
| `cursor_center_cave.asm` | `cursor-lock`: warp the cursor to the window's centre |
