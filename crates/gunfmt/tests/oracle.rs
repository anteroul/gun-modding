//! The game ships one script in source form: `data/pakhi/fam/fam_scripts.q`
//! alongside its compiled `fam_scripts.qb.xbx`. Compiling the source must
//! reproduce the shipped file exactly.

use std::path::PathBuf;

#[test]
#[ignore]
fn fam_scripts_source_compiles_to_shipped_binary() {
    let Some(dir) = std::env::var_os("GUN_DIR").map(PathBuf::from) else {
        return;
    };
    let fam = dir.join("data/pakhi/fam");
    let src = std::fs::read(fam.join("fam_scripts.q")).unwrap();
    let src: String = src.iter().map(|&b| b as char).collect();
    let id = gunfmt::game::file_id_name("pak/fam/fam_scripts.qb.xbx");
    let src = format!("#fileid #\"{id}\"\n{src}");
    let compiled = gunfmt::text::compile(&src).unwrap().write();
    let shipped = std::fs::read(fam.join("fam_scripts.qb.xbx")).unwrap();
    assert_eq!(compiled.len(), shipped.len());
    assert!(
        compiled == shipped,
        "compiled output differs from the shipped binary"
    );
}
