// The Preacher's Bell: hold the meeting house while it gets dark. The last rider to come
// in isn't one of them.
m_preachers_bell_checkpoints = {
    first = {
        checkpoint
        text = str_m_preachers_bell_first
        restartnode = m_preachers_bell_start
        zone = "z_foothills"
        run = preachers_bell_first
    }
    second = {
        checkpoint
        text = str_m_preachers_bell_second
        restartnode = m_preachers_bell_start
        zone = "z_foothills"
        run = preachers_bell_second
    }
    third = {
        checkpoint
        text = str_m_preachers_bell_third
        restartnode = m_preachers_bell_start
        zone = "z_foothills"
        run = preachers_bell_third
    }
}
preachers_bell_riders = [ m_preachers_bell_rider_1 m_preachers_bell_rider_2 m_preachers_bell_rider_3 ]
preachers_bell_last = [
    m_preachers_bell_last_1 m_preachers_bell_last_2 m_preachers_bell_last_3
    m_preachers_bell_last_4 m_preachers_bell_last_5 m_preachers_bell_last_6
]

script m_preachers_bell_DEINIT
    custom_mission_deinit
    killspawnedscript id=preachers_bell_scripts
    hide_mission_meter
    EndMusicTrack
endscript


script preachers_bell_first
    preachers_bell_begin stage=first
    Set_Current_Time time=evening
    cm_objective text=str_m_preachers_bell_first_goal
    wait 6 seconds
    <peds>=[ m_preachers_bell_first_1 m_preachers_bell_first_2 m_preachers_bell_first_3 m_preachers_bell_first_4 ]
    afterword_create peds=<peds>
    afterword_send peds=[ m_preachers_bell_first_1 m_preachers_bell_first_3 ] at=hero
    afterword_send peds=[ m_preachers_bell_first_2 m_preachers_bell_first_4 ] at=m_preachers_bell_preacher
    BlockUntilDead deathlist=<peds>
    wait 2 seconds
endscript


script preachers_bell_second
    preachers_bell_begin stage=second
    Set_Current_Time time=evening
    cm_objective text=str_m_preachers_bell_second_goal
    preachers_bell_rider ped=m_preachers_bell_rider_1 horse=m_preachers_bell_horse_1
    wait 1.5 seconds
    preachers_bell_rider ped=m_preachers_bell_rider_2 horse=m_preachers_bell_horse_2
    wait 1.5 seconds
    preachers_bell_rider ped=m_preachers_bell_rider_3 horse=m_preachers_bell_horse_3
    killspawnedscript id=custom_mission_arrows
    spawnscriptlater SetMapArrowGroup params={ group=preachers_bell_riders } id=custom_mission_arrows
    BlockUntilDead deathlist=preachers_bell_riders
    wait 2 seconds
endscript


script preachers_bell_third
    preachers_bell_begin stage=third
    Set_Current_Time time=night
    cm_objective text=str_m_preachers_bell_third_goal
    wait 2 seconds
    afterword_create peds=preachers_bell_last
    afterword_send peds=[ m_preachers_bell_last_1 m_preachers_bell_last_3 m_preachers_bell_last_5 ] at=hero
    afterword_send peds=[ m_preachers_bell_last_2 m_preachers_bell_last_4 m_preachers_bell_last_6 ] at=m_preachers_bell_preacher
    BlockUntilDead deathlist=preachers_bell_last
    killspawnedscript id=custom_mission_arrows
    EndMusicTrack
    wait 5 seconds
    Forced_CreateOnHorse name=m_preachers_bell_son horse=m_preachers_bell_son_horse
    wait 1 gameframe
    spawnscriptlater FailIfDead params={ name=m_preachers_bell_son FailMessage=str_m_preachers_bell_son_dead stage=third } id=preachers_bell_scripts
    m_preachers_bell_son:AI_GiveOrder name=Style_FollowPathCombat params={ waypoint=m_preachers_bell_way_6 movement_desc={ speed=25 point_arrival_distance=150.0 arrival_distance=100.0 } on_foot_behavior_id=Style_Balanced threats=[] }
    cm_objective text=str_m_preachers_bell_rider_goal time=2
    wait 3 seconds
    cm_objective text=str_m_preachers_bell_wait_goal
    begin
        m_preachers_bell_preacher:obj_getposition
        GetDistance objecta=m_preachers_bell_son posb=<pos>
        if (<dist_atob> < 450)
            break
        endif
        wait 5 gameframes
    repeat
    killspawnedscript id=preachers_bell_scripts
    hide_mission_meter
    m_preachers_bell_preacher:aiinfo_setinvincible
    // He gets off his horse, which would hide him while he talks.
    fadetoblack on time=0.3 alpha=1
    wait 0.4 seconds
    kill name=m_preachers_bell_son
    if IsAlive name=m_preachers_bell_son_horse
        kill name=m_preachers_bell_son_horse
    endif
    Forced_create name=m_preachers_bell_son_foot
    wait 1 gameframe
    m_preachers_bell_son_foot:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
    m_preachers_bell_preacher:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
    wait 0.5 seconds
    fadetoblack off time=0.3
    afterword_say start with=m_preachers_bell_son_foot who=m_preachers_bell_son_foot text=str_m_preachers_bell_say_1 words=9
    afterword_say with=m_preachers_bell_preacher who=m_preachers_bell_preacher text=str_m_preachers_bell_say_2 words=7
    afterword_say with=m_preachers_bell_preacher who=hero text=str_m_preachers_bell_say_3 words=4
    afterword_say end with=m_preachers_bell_preacher who=m_preachers_bell_preacher text=str_m_preachers_bell_say_4 words=7
    cm_complete
endscript


script preachers_bell_begin
    killspawnedscript id=preachers_bell_scripts
    if not IsAlive name=m_preachers_bell_preacher
        Forced_create name=m_preachers_bell_preacher
        wait 1 gameframe
    endif
    m_preachers_bell_preacher:aiinfo_sethealth 1400
    m_preachers_bell_preacher:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_Cower weight=1 } ] }
    spawnscriptlater FailIfDead params={ name=m_preachers_bell_preacher FailMessage=str_m_preachers_bell_dead stage=<stage> } id=preachers_bell_scripts
    set_mission_meter_target target=m_preachers_bell_preacher name=str_m_preachers_bell_preacher
    show_mission_meter
    spawnscriptlater preachers_bell_ring id=preachers_bell_scripts
endscript


script preachers_bell_ring
    begin
        PlaySound ChurchBell_01 vol=75
        wait 6 seconds
    repeat
endscript


// Round and round in front of the house, shooting.
script preachers_bell_rider
    Forced_CreateOnHorse name=<ped> horse=<horse>
    wait 1 gameframe
    <ped>:AI_GiveOrder name=Style_FollowPathCombat params={ waypoint=m_preachers_bell_way_1 movement_desc={ speed=40 point_arrival_distance=150.0 arrival_distance=150.0 } on_foot_behavior_id=Style_Aggressive threats=[ { name=hero init_danger=20000 min_danger=20000 } ] }
endscript
