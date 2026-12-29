// The man by the tracks in Dodge, who looks like the captain of the steamboat.
Ped_Conductor = {
    human_friend_creation_params
    sex = male
    inventory = inventory_pistol
    faction = faction_generic_friend
    // One of the steamboat's crew, always with a cap on.
    ped_body = { desc_id=Ped_SteamBoatCrew }
    ped_SteamBoatCrew_Hair = { desc_id=Ped_SteamBoatCrew_Hair01 }
    ped_SteamBoatCrew_Hat = { desc_id=Ped_SteamBoatCrew_Hat01 }
    ped_SteamBoatCrew_Tie = { desc_id=Ped_SteamBoatCrew_Tie01 }
}
// Captain Silas Holloway: a cavalryman who is otherwise only in two cutscenes.
Ped_Holloway = {
    human_creation_params
    sex = male
    inventory = inventory_MagruderMalitia_Reed
    stats = stats_magruder_malitia
    faction = faction_generic_enemy
    item_speed = item_speed_fast
    Appearance_CalverySoldier02
    voice_profile = MagMilitia
}
// Mans the gun on a keelboat.
Ped_Holloway_Gunner = {
    human_creation_params
    sex = male
    inventory = inventory_pistol
    stats = stats_cheatvision_cannon
    faction = faction_generic_enemy
    Appearance_Enforcer
    voice_profile = MagMilitia
}
// The bottle shooter, one of the game's prospectors.
Ped_BottleMan = {
    human_friend_creation_params
    sex = male
    inventory = inventory_pistol
    stats = stats_cheapvision
    faction = faction_generic_friend
    Appearance_Prospector01
    voice_profile_options = GenericMaleVoices
}
// The mail rider the Kragen boys shot. The game's own have a gun and an old man's voice.
Ped_MailRider = {
    human_friend_creation_params
    sex = male
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend
    Appearance_PonyQuest
    voice_profile_options = GenericMaleVoices
}
// The federal marshal of the rescue missions.
Ped_AfterwordMarshal = {
    human_friend_creation_params
    sex = male
    inventory = inventory_pistol
    stats = stats_cheapvision
    faction = faction_generic_friend
    Appearance_JoeKragen
}
Ped_Moonshiner = {
    human_creation_params
    sex = male
    inventory = inventory_fist
    stats = stats_standard_hostage_no_escape
    faction = faction_generic_friend
    ped_body = { desc_id=Ped_LVMale01 }
    ped_LVMale_Stash = { desc_id=Ped_LVMaleStash03 }
    voice_profile_options = GenericMaleVoices
}
Ped_MoonshineDeputy = {
    human_friend_creation_params
    sex = male
    inventory = inventory_rifle
    stats = stats_cheapvision
    faction = faction_generic_friend
    Appearance_Deputy_EJ
}
// A bowler hat and a moustache.
Ped_Irish = {
    human_creation_params
    sex = male
    inventory = inventory_pistol
    stats = stats_supervision
    faction = faction_generic_enemy
    ped_EmpireMale_Ped_Head = { desc_id=Ped_SteamBoatPsngrM_Head01 }
    ped_EmpireMale_Ped_Hat = { desc_id=Ped_SteamBoatPsngrM_Hat06 }
    ped_EmpireMale_Ped_Hair = { desc_id=Ped_SteamBoatPsngrM_Hair04 }
    ped_LVMale_Stash = { desc_id=Ped_LVMaleStash01 }
    ped_EmpireMale_Ped_Vest = { desc_id=Ped_SteamBoatPsngrM_Vest03 }
    ped_EmpireMale_Ped_Jacket = { desc_id=Ped_SteamBoatPsngrM_Jacket02 }
    ped_EmpireMale_Ped_Pants = { desc_id=Ped_SteamBoatPsngrM_Pants01 }
    voice_profile_options = GenericMaleVoices
}
// Colton as somebody else sees him, for scenes.
Ped_AfterwordColton = {
    human_creation_params
    sex = male
    ped_body = { desc_id=Ped_KragenColton }
    inventory = inventory_fist
    faction = faction_generic_friend
    triggerscript = NullScript
}
