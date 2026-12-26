{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  packages = with pkgs; [ rustc cargo clippy rustfmt rust-analyzer ];

  # gun-viewer opens these while running; its build script adds them to the
  # binary's search path.
  GUN_VIEWER_LIBS = with pkgs; lib.makeLibraryPath [
    libGL
    libxkbcommon
    wayland
    libx11
    libxcursor
    libxi
    libxrandr
    libxcb
  ];
}
