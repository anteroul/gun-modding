// The game's own list and script without the poker tournament.
tracked_stats_menu_struct = [
    { id=ts_GameComplete text="GAME COMPLETE" }
    { id=ts_Story text="  " }
    { id=ts_SideMissions text="  SIDE MISSIONS" }
    { id=ts_Hunting text="  HUNTING" }
    { id=ts_Bounties text="  BOUNTIES COLLECTED" }
    { id=ts_RanchHand text="  RANCH HAND" }
    { id=ts_PonyExpress text="  PONY EXPRESS" }
    { id=ts_Rescue text="  RESCUE" }
    { id=ts_LawMan text="  LAW MAN" }
    { type=blank }
    { id=heading1 type=heading }
    { type=blank }
    { id=ts_Upgrades text="UPGRADES" }
    { id=ts_Weapons text="WEAPONS" }
    { id=ts_Gold text="GOLD" }
    { id=ts_Kills text="KILLS" }
    { id=ts_FriendliesKilled text="INNOCENTS KILLED" }
    { id=ts_EnemiesKilled text="ENEMIES KILLED" }
    { id=ts_EKHeadShot text="  HEADSHOTS" }
    { id=ts_EKWeaponShot text="  WEAPON SHOTS" }
    { id=ts_EKQuickDraw text="  QUICKDRAW KILLS" }
    { id=ts_EKMelee text="  MELEE KILLS" }
    { id=ts_EKExplosive text="  EXPLOSIVE KILLS" }
    { id=ts_EKBurn text="  BURN KILLS" }
    { id=ts_EKHorseTrample text="  HORSE TRAMPLE" }
    { type=blank }
    { id=heading_horses type=heading }
    { type=blank }
    { id=ts_HorsesLost text="HORSES LOST" }
    { id=ts_HorsesKilled text="HORSES KILLED" }
]

script menu_update_tracked_stats
    <story_total>=0.0
    hero:heroinfo_getmainmission
    if GotParam main_mission
        if StructureContains structure=missionlinks <main_mission>
            <name>=(missionlinks.<main_mission>.text)
            ts_Story:update_ts value=<name> center
        endif
        get_main_mission_completeness
        <story_total>=<main_percent>
    endif
    <side_mission_total>=0.0
    hero:heroinfo_getprogression
    get_hunting_completeness
    <hunting_total>=<hunting_percent>
    FormatText textname=text "%f" f=<hunting_total> decimalplaces=0
    ts_Hunting:update_ts value=<text> post="%"
    get_side_mission_completeness {
    SM=[ m_s_bounty1 m_s_bounty2 m_s_bounty3 m_s_bounty4
    m_s_bounty5 m_s_bounty6 m_s_bounty7 m_s_bounty8
    m_s_bounty9 m_s_bounty10 m_s_bounty11 m_s_bounty12
    ]
    progression=<progression>
    }
    <bounty_total>=<SM_percent>
    FormatText textname=text "%f" f=<bounty_total> decimalplaces=0
    ts_Bounties:update_ts value=<text> post="%"
    get_side_mission_completeness {
    SM=[ m_s_hc ]
    progression=<progression>
    }
    <ranch_hand_total>=<SM_percent>
    FormatText textname=text "%f" f=<ranch_hand_total> decimalplaces=0
    ts_RanchHand:update_ts value=<text> post="%"
    get_side_mission_completeness {
    SM=[ m_s_pex_starter
    m_s_pex2
    m_s_pex_stumpy
    m_s_pex1
    m_s_pex_cletus
    m_s_pex_attorney
    m_s_pex_jesse
    m_s_pex_speedy
    m_s_pex_shopkeep
    m_s_pex_mayor
    ]
    progression=<progression>
    }
    <pex_total>=<SM_percent>
    FormatText textname=text "%f" f=<pex_total> decimalplaces=0
    ts_PonyExpress:update_ts value=<text> post="%"
    get_side_mission_completeness {
    SM=[ m_s_re m_s_re2 ]
    progression=<progression>
    }
    <re_total>=<SM_percent>
    FormatText textname=text "%f" f=<re_total> decimalplaces=0
    ts_Rescue:update_ts value=<text> post="%"
    get_side_mission_completeness {
    SM=[ m_s_ktp m_s_ktp2 ]
    progression=<progression>
    }
    <lawman_total>=<SM_percent>
    FormatText textname=text "%f" f=<lawman_total> decimalplaces=0
    ts_LawMan:update_ts value=<text> post="%"
    <side_mission_total>=(<bounty_total> + <ranch_hand_total> + <hunting_total> + <pex_total> + <re_total> + <lawman_total>)
    <side_mission_total>=(<side_mission_total> / 6.0)
    FormatText textname=text "%f" f=<side_mission_total> decimalplaces=0
    ts_SideMissions:update_ts value=<text> post="%"
    FormatText textname=text "%f" f=((<story_total> + <side_mission_total>) * 0.5) decimalplaces=0
    ts_GameComplete:update_ts value=<text> post="%"
    <num_upgrades>=0
    hero:heroinventory_getitemsoftype type=dodgeupgrades
    <num_upgrades>=(<num_upgrades> + <array_size>)
    hero:heroinventory_getitemsoftype type=empireupgrades
    <num_upgrades>=(<num_upgrades> + <array_size>)
    hero:heroinventory_getitemsoftype type=indianupgrades
    <num_upgrades>=(<num_upgrades> + <array_size>)
    ts_Upgrades:update_ts value=<num_upgrades> post=" of 30"
    <num_weapons>=0
    hero:heroinventory_getitemsoftype type=pistol
    <num_weapons>=(<num_weapons> + <array_size>)
    hero:heroinventory_getitemsoftype type=rifle
    <num_weapons>=(<num_weapons> + <array_size>)
    hero:heroinventory_getitemsoftype type=shotgun
    <num_weapons>=(<num_weapons> + <array_size>)
    hero:heroinventory_getitemsoftype type=sharpshooter
    <num_weapons>=(<num_weapons> + <array_size>)
    hero:heroinventory_getitemsoftype type=melee
    <num_weapons>=(<num_weapons> + <array_size>)
    hero:heroinventory_getitemsoftype type=thrown
    <num_weapons>=(<num_weapons> + <array_size>)
    hero:heroinventory_getitemsoftype type=bow
    <num_weapons>=(<num_weapons> + <array_size>)
    ts_Weapons:update_ts value=<num_weapons> post=" of 20"
    ts_Gold:update_ts value=(tracked_stats.gold_collected) post=" of 44"
    ts_Kills:update_ts value=(tracked_stats.friendlies_killed + tracked_stats.enemies_killed)
    ts_FriendliesKilled:update_ts value=(tracked_stats.friendlies_killed)
    ts_EnemiesKilled:update_ts value=(tracked_stats.enemies_killed)
    ts_EKHeadShot:update_ts value=(tracked_stats.enemy_headshots)
    ts_EKWeaponShot:update_ts value=(tracked_stats.enemy_weapon_shots)
    ts_EKQuickDraw:update_ts value=(tracked_stats.enemy_quick_draw_kills)
    ts_EKMelee:update_ts value=(tracked_stats.enemy_melee_kills)
    ts_EKExplosive:update_ts value=(tracked_stats.enemy_explosive_kills)
    ts_EKBurn:update_ts value=(tracked_stats.enemy_burn_kills)
    ts_EKHorseTrample:update_ts value=(tracked_stats.enemy_horse_trample)
    ts_HorsesLost:update_ts value=(tracked_stats.horses_lost)
    ts_HorsesKilled:update_ts value=(tracked_stats.horses_killed)
    hero:heroinfo_settags last_tracked_stats={ (tracked_stats) }
endscript
