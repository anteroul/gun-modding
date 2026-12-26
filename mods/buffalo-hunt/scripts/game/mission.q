// The mission's files (m_s_hb) are still in the game. It was only missing
// from these lists.
missionlinks = #merge {
    m_s_hb = {
        text = "BUFFALO HUNT"
        name = "m_s_hb"
        level = Level_WWW
        ped = 20
        next = m_mainmenu
        start_zone = "Z_badlands"
        type = dev
        custom_mission
        custom_stats = 40
        custom_items = WeaponLoadout_BuffaloHunt
        load_text = "A hunter out in the Badlands has more buffalo than he can handle. He could use someone with a horse."
    }
}

// A buffalo has 400 health. Ned's Ferguson does 200 a shot, twice as much as
// the Winchester, but holds a single bullet. The ammo belt comes first: with
// it the rifle is filled up to 45 bullets instead of 30.
WeaponLoadout_BuffaloHunt = {
    items = [
        { item=riflecap_1 type=empireupgrades }
        { item=speedloadr_1 type=empireupgrades }
        { item=PISTOL_02 type=pistol loaded }
        { item=Ned_Rifle type=rifle loaded full_carried_ammo }
        { item=knife type=melee }
    ]
    ammo = [ ]
}

custom_missions_list = #append [
    { id=custom_mission_m_s_hb text="BUFFALO HUNT" pad_choose_script=custom_mission_choose pad_choose_params={ mission_pak=m_s_hb } hilite_scale=1.9 }
]
