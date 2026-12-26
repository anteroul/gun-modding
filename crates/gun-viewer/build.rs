//! On NixOS, window and OpenGL libraries aren't where programs look for them.
//! `shell.nix` says where they are.

fn main() {
    println!("cargo::rerun-if-env-changed=GUN_VIEWER_LIBS");
    println!("cargo::rerun-if-changed=build.rs");
    if let Ok(dirs) = std::env::var("GUN_VIEWER_LIBS") {
        println!("cargo::rustc-link-arg-bins=-Wl,-rpath,{dirs}");
    }
}
