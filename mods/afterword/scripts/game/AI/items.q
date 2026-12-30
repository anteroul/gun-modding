// The models of the gunsmith's rifles, when someone holds them. For which name is
// which, see weapon.q.
items = #merge {
    RIFLE_START = { rifle_item_default_params gun_use_sound=Weapon_SFX_Rifle01 }
    joe_kragen_rifle = {
        rifle_item_default_params
        profile = Item_Rifle_04
        ranged_decapitation_dist = 1000
        gun_use_sound = Weapon_SFX_Sharpshooter01
    }
    // The game's own joe_kragen_rifle, for Joe Kragen.
    npc_kragen_rifle = {
        rifle_item_default_params
        item_use_delay_secs = 0.3
        item_use_duration_secs = 0.6
        item_use_duration_offset_secs = 0.4
        item_reload_duration_secs = 2.0
        item_reload_duration_offset_secs = 0.5
        item_max_range_inches = 2000
        item_disarmable_bone_groups = [ ]
        ranged_damage = 100
        gun_use_sound = Weapon_SFX_RifleKragen
    }
}
