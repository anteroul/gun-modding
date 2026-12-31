// Captain Silas Holloway: a cavalryman who is otherwise only in two cutscenes.
Ped_Holloway = {
    human_creation_params
    sex = male
    inventory = inventory_MagruderMalitia_Reed
    stats = stats_magruder_malitia
    faction = faction_generic_enemy
    item_speed = item_speed_fast
    Appearance_CalverySoldier01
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
// Throws dynamite in the yard of the fort.
Ped_Holloway_Bomber = {
    human_creation_params
    sex = male
    inventory = inventory_dynamite_nodrop_nomelee
    stats = stats_magruder_malitia
    faction = faction_generic_enemy
    item_speed = item_speed_fast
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
// Has nothing left, not even a gun.
Ped_HorseOwner = {
    human_friend_creation_params
    sex = male
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend
    Appearance_Rancher
    voice_profile = rancher
}
// Owes more than he has.
Ped_DebtGambler = {
    human_friend_creation_params
    sex = male
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend
    Appearance_GenericMale_3
    voice_profile_options = GenericMaleVoices
}
Ped_LoanShark = {
    human_creation_params
    sex = male
    inventory = inventory_pistol
    stats = stats_debt
    faction = faction_generic_enemy
    // A steamboat passenger's clothes, the flashiest there are.
    ped_SteamBoatPsngrM_Head = { desc_id=Ped_SteamBoatPsngrM_Head01 }
    ped_SteamBoatPsngrM_Hat = { desc_id=Ped_SteamBoatPsngrM_Hat01 }
    ped_SteamBoatPsngrM_Hair = { desc_id=Ped_SteamBoatPsngrM_Hair04 }
    ped_SteamBoatPsngrM_Vest = { desc_id=Ped_SteamBoatPsngrM_Vest04 }
    ped_SteamBoatPsngrM_Jacket = { desc_id=Ped_SteamBoatPsngrM_Jacket06 }
    ped_SteamBoatPsngrM_Pants = { desc_id=Ped_SteamBoatPsngrM_Pants01 }
    voice_profile_options = HoodooMenVoices
}
// The men in Fastest Gun.
Ped_DuelYoung = {
    human_creation_params
    sex = male
    inventory = inventory_pistol
    faction = faction_generic_enemy
    Appearance_Outlaw_1
    voice_profile_options = GenericMaleVoices
}
Ped_DuelSecond = {
    human_creation_params
    sex = male
    inventory = inventory_pistol
    faction = faction_generic_enemy
    Appearance_Empire_Pistol
    voice_profile_options = HoodooMenVoices
}
Ped_DuelRudd = {
    human_creation_params
    sex = male
    inventory = inventory_pistol
    faction = faction_generic_enemy
    Appearance_Blade
    voice_profile_options = HoodooMenVoices
}
// Pruitt's men open fire from close by, on two who stand in the open.
stats_debt = { stats_standard health=health_semitough accuracy=accuracy_bad }
Ped_DebtMan = {
    human_creation_params
    sex = male
    inventory = inventory_pistol
    stats = stats_debt
    faction = faction_generic_enemy
    Appearance_Empire_Pistol
    voice_profile_options = HoodooMenVoices
}
// The guard Seth paid: the last man on the Night Train, and the wounded one at the end of
// In Your Name. Always the same clothes, so that he can be recognized.
Ped_NightTrainGuard = {
    human_friend_creation_params
    sex = male
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend
    ped_body = { desc_id=Ped_HD_deputy_1 }
    ped_Hoodoo_deputy_stache = { desc_id=HD_dep_stache }
    ped_Hoodoo_deputy_hats = { desc_id=HD_dep_hat02 }
    ped_Hoodoo_deputy_pants = { desc_id=HD_dep_pants02 }
    ped_Hoodoo_deputy_shirts = { desc_id=HD_dep_shirt02 }
    ped_Hoodoo_deputy_belts = { desc_id=HD_dep_belt2 }
    ped_Hoodoo_deputy_vests = { desc_id=HD_dep_vest02 }
    voice_profile_options = HoodooMenVoices
}
// A barber, whatever the Red Hand say.
Ped_WrongMan = {
    human_friend_creation_params
    sex = male
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend
    Appearance_GenericMale_3
    voice_profile_options = GenericMaleVoices
}
// His brother.
Ped_WrongMansBrother = {
    human_friend_creation_params
    sex = male
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend
    Appearance_GenericMale_2
    voice_profile_options = GenericMaleVoices
}
// Rings the bell every evening. One of Dodge's townsmen, all in dark clothes and
// without the gun belt.
Ped_Preacher = {
    human_friend_creation_params
    sex = male
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend
    ped_DodgeHeads = { desc_id=Ped_DodgeHead01 }
    ped_DodgeJackets = { desc_id=Ped_DodgeJacket01 }
    ped_DodgeLegs = { desc_id=Ped_DodgeLegs01 }
    ped_DodgeHats = { desc_id=Ped_DodgeHat01 }
    ped_DodgeShoes = { desc_id=ped_DodgeShoes }
    ped_DodgeBeards = { desc_id=Ped_DodgeBeard01 }
    ped_DodgeMustaches = { desc_id=Ped_DodgeMustaches01 }
    voice_profile_options = GenericMaleVoices
}
Ped_PreachersSon = {
    human_friend_creation_params
    sex = male
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend
    Appearance_GenericMale_2
    voice_profile_options = GenericMaleVoices
}
// Outhouse Trouble: the man who sells maps, another of Dodge's townsmen, and the ones who
// bought them.
Ped_Finch = {
    human_friend_creation_params
    sex = male
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend
    ped_DodgeHeads = { desc_id=Ped_DodgeHead01 }
    ped_DodgeJackets = { desc_id=Ped_DodgeJacket02 }
    ped_DodgeLegs = { desc_id=Ped_DodgeLegs02 }
    ped_DodgeHats = { desc_id=Ped_DodgeHat02 }
    ped_DodgeShoes = { desc_id=ped_DodgeShoes }
    ped_DodgeMustaches = { desc_id=Ped_DodgeMustaches02 }
    voice_profile_options = GenericMaleVoices
}
Ped_MapBuyer = {
    human_creation_params
    sex = male
    inventory = inventory_pistol
    stats = stats_debt
    faction = faction_generic_enemy
    Appearance_Empire_Pistol
    voice_profile_options = HoodooMenVoices
}
Ped_MapShotgun = {
    human_creation_params
    sex = male
    inventory = inventory_shotgun
    stats = stats_debt
    faction = faction_generic_enemy
    Appearance_Empire_Shotgun
    voice_profile_options = HoodooMenVoices
}
Ped_MapMiner = {
    human_creation_params
    sex = male
    inventory = inventory_pistol
    stats = stats_debt
    faction = faction_generic_enemy
    Appearance_Prospector01
    voice_profile_options = GenericMaleVoices
}
Ped_MapBig = {
    human_creation_params
    sex = male
    inventory = inventory_shotgun
    stats = stats_debt
    faction = faction_generic_enemy
    Appearance_Prospector01
    scale = (1.25, 1.25, 1.25)
    voice_profile_options = GenericMaleVoices
}
// The bounty hunters in Ned's Bottle.
Ped_HunterPistol = {
    human_creation_params
    sex = male
    inventory = inventory_pistol
    faction = faction_generic_enemy
    Appearance_Empire_Pistol
    voice_profile_options = HoodooMenVoices
}
Ped_HunterRifle = {
    human_creation_params
    sex = male
    inventory = inventory_rifle
    faction = faction_generic_enemy
    Appearance_Empire_Rifle
    voice_profile_options = HoodooMenVoices
}
// Two fingers short.
Ped_Soapy_Fingers = {
    human_friend_creation_params
    sex = male
    ped_body = { desc_id=Ped_Soapy_Fingers_Body }
    ped_m_head = { desc_id=Ped_Soapy_Fingers_Head }
    scale = (0.93, 0.93, 0.93)
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend
    voice_profile = Soapy
}
Ped_Teller = {
    human_friend_creation_params
    sex = male
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend
    Appearance_GenericMale_3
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
    // His head is made to be worn under a hat: the top is missing.
    ped_LVMale_hats = { desc_id=Ped_LVMaleHat02 }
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
// In Your Name: the rancher's family, and Seth's men.
stats_name_rancher = { stats_standard_friend health=health_name_rancher }
health_name_rancher = { health=900.0 }
stats_name_wife = { stats_standard_friend health=health_name_wife }
health_name_wife = { health=500.0 }
Ped_NameRancher = {
    human_friend_creation_params
    sex = male
    inventory = inventory_shotgun
    stats = stats_name_rancher
    faction = faction_generic_friend
    Appearance_Rancher
    voice_profile = rancher
}
Ped_NameWife = {
    human_friend_creation_params
    sex = female
    referencechecksum = gun
    skeletonname = ped_female_accessory_skirt
    soundtype = female
    inventory = inventory_fist
    stats = stats_name_wife
    faction = faction_generic_friend_female
    anim_profile = Ped_Female_anim_profile01
    Appearance_RancherMom
    voice_profile = female
}
// Sisters: the missions have one set of settlers' clothes.
girl_params_name = {
    human_friend_creation_params
    sex = female
    referencechecksum = gun
    skeletonname = ped_female_accessory_skirt
    soundtype = female
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend_female
    anim_profile = Ped_Female_anim_profile01
    ped_SteamBoatPsngrF_Hair = { desc_id=Ped_SteamBoatPsngrF_Hair05 }
    ped_SteamBoatPsngrF_Head = { desc_id=Ped_SteamBoatPsngrF_Head01 }
    ped_SteamBoatPsngrF_Dress = { desc_id=Ped_SteamBoatPsngrF_Dress03 }
    ped_SteamBoatPsngrF_Arm = { desc_id=Ped_SteamBoatPsngrF_Arm01 }
    ped_SteamBoatPsngrF_Shirt = { desc_id=Ped_SteamBoatPsngrF_Shirt01 }
    voice_profile = female
}
Ped_NameGirl_1 = {
    girl_params_name
    ped_SteamBoatPsngrF_Waistcoat = { desc_id=Ped_SteamBoatPsngrF_Waistcoat03 }
    scale = (1.03, 1.03, 1.03)
}
Ped_NameGirl_2 = {
    girl_params_name
    scale = (0.99, 0.99, 0.99)
}
Ped_NameGirl_3 = {
    girl_params_name
    scale = (0.93, 0.93, 0.93)
}
Ped_NameBomber = {
    human_creation_params
    sex = male
    inventory = inventory_cocktail_nodrop_nomelee
    stats = stats_standard
    faction = faction_generic_enemy
    Appearance_Empire_Pistol
    voice_profile_options = HoodooMenVoices
}
// Stands unseen at a wall of the farmhouse: they can only throw at people.
Ped_NameTarget = {
    human_friend_creation_params
    sex = male
    inventory = inventory_fist
    stats = stats_cheapvision
    faction = faction_generic_friend
    Appearance_Rancher
}
Ped_NameSoldier = {
    human_creation_params
    sex = male
    inventory = inventory_rifle
    stats = stats_standard
    faction = faction_generic_enemy
    Appearance_Enforcer
    voice_profile = MagMilitia
}
// Holloway alone on the mountain: he dodges like the game's Hollister.
stats_holloway_last = {
    stats_Hollister
    health = { health=4500.0 crit_damage_percent_cap=150.0 }
}
inventory_last_stand_rifle = {
    disarmable = false
    slots = [
        { item_carry_slot_id=fist carried_uses=-1 }
        { item_carry_slot_id=rifle carried_uses=-1 }
    ]
    items = [
        { item_id=fist loaded_uses=-1 }
        { item_id=Hollister_Rifle loaded_uses=-1 }
    ]
}
inventory_last_stand_sword = {
    disarmable = false
    slots = [
        { item_carry_slot_id=fist carried_uses=-1 }
        { item_carry_slot_id=knife carried_uses=-1 }
    ]
    items = [
        { item_id=fist loaded_uses=-1 }
        { item_id=super_sabre loaded_uses=-1 }
    ]
}
Ped_Holloway_Last = {
    human_creation_params
    sex = male
    inventory = inventory_last_stand_rifle
    stats = stats_holloway_last
    faction = faction_generic_enemy
    item_speed = item_speed_fast
    Appearance_CalverySoldier01
    voice_profile = MagMilitia
}
// The Apaches move like the Blackfeet: their own way of moving isn't in the mission.
Ped_LastManyWounds = {
    human_friend_creation_params
    sex = male
    voice_profile = ManyWounds
    skeletonname = gun_accessory_loincloth
    referencechecksum = gun
    soundtype = apache
    inventory = inventory_tomahawk_rifle_nodrop
    stats = stats_boss
    faction = faction_fort_friend
    anim_profile = [ Blackfoot_Options Human_PistolRifle_Options ]
    Appearance_Loco
}
Ped_LastApache = {
    human_friend_creation_params
    sex = male
    soundtype = apache
    inventory = inventory_tomahawk_rifle_nodrop
    stats = stats_magruder_malitia
    faction = faction_fort_friend
    anim_profile = [ Blackfoot_Options Human_PistolRifle_Options ]
    Appearance_Apache_1
    voice_profile_options = ApacheVoices
}
Ped_LastBlackfoot = {
    human_friend_creation_params
    sex = male
    soundtype = apache
    inventory = inventory_tomahawk_rifle_nodrop
    stats = stats_magruder_malitia
    faction = faction_fort_friend
    anim_profile = [ Blackfoot_Options Human_PistolRifle_Options ]
    Appearance_Blackfoot_1_Friendly
    voice_profile_options = BlackfootVoices
}
