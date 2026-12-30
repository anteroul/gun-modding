// The gunsmith's rifles, made from Joe Kragen's. Neither has a model of its own in
// the game: the Henry looks like the Winchester, and the Colt like the Remington in his
// hands and the Sharps up close. (The Remington loses its barrel there as a rifle.)
// Neither is worse than Ned's Ferguson: 200 damage, and a shot every 0.8 seconds.
//
// They take the names of two rifles that the game has but never gives the player. A
// save with a name that the game doesn't know crashes it, so with names of their own
// the saves would stop working without this mod.
//   RIFLE_START       the Henry 1860
//   joe_kragen_rifle  the Colt revolving rifle 1855. Joe's is now npc_kragen_rifle
// The third spare one, Winchester_Rifle_1866, crashes when it's drawn: it isn't in
// the game's `items`.
weapons = #merge {
    RIFLE_START = {
        type = rifle
        string = "HENRY 1860"
        hud_name = ""
        description = "Sixteen shots, each as hard as Ned's Ferguson, and a lever quick enough to empty it in seconds."
        Icon = inv_rifle_HENRY1860rep_152
        ui_damage = 9
        ui_accuracy = 8
        ui_reload = 6
        reticle3d = Global_Reticle_Rifle_Blend
        reticle3d2 = Global_Reticle_Rifle_Diffuse
        stance = secondary_weapon
        Stance_Mounted = mounted
        trigger = press
        ammo_functionality = standard
        allow_zoom
        damage = 200
        ReticleWidth = 0.02
        reticle_width_type = rifle_reticle_width
        firerecoveryduration = 0.28
        ReloadDuration = 1.8
        bulletcapacity = 16
        reticlerange = 2400
        standarddamagerange = 1400
        absolutemaxrange = 2800
        soundpak = "Winchester_Rifle_1866"
        first_person_pak = "winchester"
        first_person_model = "weapons\FP_Winchester\FP_Winchester.skin"
        first_person_weapon_skeleton = winchester1867
        first_person_weapon_object_offset = (0.0, 0.0, 0.0)
        first_person_anim_tree = Hero_FirstPersonWeapon_AnimTree
        first_person_anim_behavior = Behavior_PlayControl_FirstPersonWeapon_Anims_CarriedWeapon_Base
        first_person_anim_behavior_params = rifle_first_person_anim_behavior_params
        gun_first_person_use_effects_params = first_person_rifle_use_effects_params
    }
    joe_kragen_rifle = {
        type = rifle
        string = "COLT REVOLVING RIFLE 1855"
        hud_name = ""
        description = "A six-shooter the length of a rifle. Nothing with a trigger hits harder."
        Icon = inv_rifle_COLT1855revolving_159
        ui_damage = 10
        ui_accuracy = 9
        ui_reload = 5
        reticle3d = Global_Reticle_Rifle_Blend
        reticle3d2 = Global_Reticle_Rifle_Diffuse
        stance = secondary_weapon
        Stance_Mounted = mounted
        trigger = press
        ammo_functionality = standard
        allow_zoom
        damage = 300
        ReticleWidth = 0.02
        reticle_width_type = rifle_reticle_width
        firerecoveryduration = 0.45
        ReloadDuration = 2
        bulletcapacity = 6
        reticlerange = 2800
        standarddamagerange = 1800
        absolutemaxrange = 3200
        soundpak = "SHARPSHOOTER_01"
        first_person_pak = "colt1855"
        first_person_model = "weapons\FP_colt1855\FP_colt1855.skin"
        first_person_weapon_skeleton = winchester1867
        first_person_weapon_object_offset = (0.0, 0.0, 0.0)
        first_person_anim_tree = Hero_FirstPersonWeapon_AnimTree
        first_person_anim_behavior = Behavior_PlayControl_FirstPersonWeapon_Anims_CarriedWeapon_Base
        first_person_anim_behavior_params = rifle_first_person_anim_behavior_params
        gun_first_person_use_effects_params = first_person_rifle_use_effects_params
    }
}

// The Colt shows a revolver's cylinder for its ammo instead of the Winchester's dial.
weapontypes = #merge {
    rifle = {
        slot = secondary
        string = "RIFLE"
        reload_anim_group = reload_rifle
        HUD_ReloadScript = gun_store_hud_reload
        HUD_FireScript = gun_store_hud_fire
        HUD_CreateScript = gun_store_hud_create
        Barrel = hud_frame_gun_rifle_round
        Barrel_BG = hud_frame_gun_rifle_round_bg
        HUD_BulletCountPos = (40.0, 0.0)
        Camera_WalkingDrawn = Walking_Rifle_WeaponDrawn_CameraSet
        Camera_WalkingZoomed = Walking_Rifle_Zoomed
        Camera_MountedDrawn = Mounted_Rifle_WeaponDrawn
        Camera_MountedZoomed = Mounted_Rifle_Zoomed
        DrawnLocation = righthand
        HolsteredLocation = BackHolster
    }
}

script gun_store_hud_create
    hero:weapon_getactiveweapon
    if (<activeweaponname>=joe_kragen_rifle)
        HUD_Pistol_Create <...>
    else
        HUD_Rifle_Create <...>
    endif
endscript


script gun_store_hud_fire
    hero:weapon_getactiveweapon
    if (<activeweaponname>=joe_kragen_rifle)
        HUD_Pistol_Fire <...>
    else
        HUD_Rifle_Fire <...>
    endif
endscript


script gun_store_hud_reload
    hero:weapon_getactiveweapon
    if (<activeweaponname>=joe_kragen_rifle)
        HUD_Pistol_Reload <...>
        // A pistol shows no number, since it never runs out.
        HUD_Set_Ammo_Text ammo=<carried_ammo>
    else
        HUD_Rifle_Reload <...>
    endif
endscript
