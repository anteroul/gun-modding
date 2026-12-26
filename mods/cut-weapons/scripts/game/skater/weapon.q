// The game's own entries with three changes. The Colt had the same name as the
// starting one ("COLT NAVY REVOLVER 1851"). Joe Kragen's rifle was a Winchester
// with less range, though its menu bars promise a faster, stronger gun: it now
// does 120 damage instead of 100 and waits 0.35 s between shots instead of 0.6.
weapons = #merge {
    Colt_Navy_1851 = {
        type = pistol
        string = "IMPROVED COLT NAVY"
        hud_name = ""
        Icon = inv_pistol_colt1860army_122
        ui_damage = 4
        ui_accuracy = 5
        ui_reload = 7
        reticle3d = Global_Reticle_Pistol_Blend
        reticle3d2 = Global_Reticle_Pistol_Diffuse
        stance = primary_weapon
        Stance_Mounted = mounted
        trigger = press
        ammo_functionality = standard_infinite_carried
        damage = 45
        ReticleWidth = 0.045
        reticle_width_type = pistol_reticle_width
        firerecoveryduration = 0.2
        ReloadDuration = 0.9
        bulletcapacity = 6
        reticlerange = 1400
        standarddamagerange = 400
        absolutemaxrange = 1450
        soundpak = "Colt_Navy_1851"
        first_person_pak = "colt"
        first_person_model = "weapons\FP_Colt\FP_Colt.skin"
        first_person_weapon_skeleton = fp_colts
        first_person_weapon_object_offset = (0.0, 0.0, 0.0)
        first_person_anim_tree = Hero_FirstPersonWeapon_AnimTree
        first_person_anim_behavior = Behavior_PlayControl_FirstPersonWeapon_Anims_CarriedWeapon_Base
        first_person_anim_behavior_params = pistol_first_person_anim_behavior_params
        gun_first_person_use_effects_params = first_person_pistol_use_effects_params
    }
    joe_kragen_rifle = {
        type = rifle
        string = "JOE KRAGEN'S RIFLE"
        hud_name = ""
        Icon = inv_rifle_hawken_169
        ui_damage = 7
        ui_accuracy = 9
        ui_reload = 4
        reticle3d = Global_Reticle_Rifle_Blend
        reticle3d2 = Global_Reticle_Rifle_Diffuse
        stance = secondary_weapon
        Stance_Mounted = mounted
        trigger = press
        ammo_functionality = standard
        allow_zoom
        damage = 120
        ReticleWidth = 0.02
        reticle_width_type = rifle_reticle_width
        firerecoveryduration = 0.35
        ReloadDuration = 2
        bulletcapacity = 17
        reticlerange = 2000
        standarddamagerange = 1000
        absolutemaxrange = 2400
        soundpak = "joe_kragen_rifle"
        first_person_pak = "winchester"
        first_person_model = "weapons\FP_Winchester\FP_Winchester.skin"
        first_person_weapon_skeleton = winchester1867
        first_person_weapon_object_offset = (0.0, 0.0, 0.0)
        first_person_anim_tree = Hero_FirstPersonWeapon_AnimTree
        first_person_anim_behavior = Behavior_PlayControl_FirstPersonWeapon_Anims_CarriedWeapon_Base
        first_person_anim_behavior_params = rifle_first_person_anim_behavior_params
        gun_first_person_use_effects_params = first_person_rifle_use_effects_params
    }
}
