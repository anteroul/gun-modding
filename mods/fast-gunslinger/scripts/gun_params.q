// Patch for scripts\gun_params.qb.xbx.
// `#merge` changes only the listed fields of the existing struct.
// Stock values: run_speed = 250, max_health = { health (200.0, 400.0) }
// (max_health scales from the first to the second number as the Health stat grows.)

gunslingerwalkparameters = #merge {
    run_speed = 375
    max_health = { health (400.0, 800.0) }
}
