// Horse Thief: ride him down, without hitting the horse he is on, and take her back.
m_horse_thief_checkpoints = {
    chase = {
        checkpoint
        text = str_m_horse_thief_chase
        restartnode = m_horse_thief_start
        zone = "z_seplains"
        run = horse_thief_chase
    }
    back = {
        checkpoint
        text = str_m_horse_thief_back
        restartnode = m_horse_thief_start_back
        zone = "z_badlands"
        run = horse_thief_back
    }
}

// Colton's horse does better at full gallop.
horse_thief_ride = { speed=45 point_arrival_distance=150.0 arrival_distance=150.0 }

script m_horse_thief_DEINIT
    custom_mission_deinit
    killspawnedscript id=horse_thief_scripts
    MapArrowHide
    EndMusicTrack
endscript


script horse_thief_chase
    killspawnedscript id=horse_thief_scripts
    afterword_saddle_up
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    Forced_CreateOnHorse name=m_horse_thief_man horse=m_horse_thief_horse
    wait 1 gameframe
    m_horse_thief_man:aiinfo_sethealth 300
    m_horse_thief_man:agent_initfactions faction_set=faction_generic_enemy
    m_horse_thief_man:inventory_disabledisarm
    horse_thief_guard horse=m_horse_thief_horse stage=chase
    m_horse_thief_man:AI_GiveOrder name=Style_FollowPathCombat params={ waypoint=m_horse_thief_way_04 movement_desc=horse_thief_ride on_foot_behavior_id=Style_Aggressive threats=[ { name=hero init_danger=99999 min_danger=1 } ] }
    horse_thief_mark who=m_horse_thief_man name=str_m_horse_thief_thief
    cm_objective text=str_m_horse_thief_chase_goal
    spawnscriptlater horse_thief_watch id=horse_thief_scripts
    BlockUntilDead deathlist=[ m_horse_thief_man ]
    killspawnedscript name=horse_thief_watch
    m_horse_thief_horse:StandIdle
    // His arrow goes away with him.
    wait 0.5 seconds
    horse_thief_mount horse=m_horse_thief_horse
endscript


// The horse from the chase, or after a restart one that waits where Colton does.
script horse_thief_back
    <horse>=m_horse_thief_horse
    if not IsAlive name=<horse>
        <horse>=m_horse_thief_horse_back
        Forced_create name=<horse>
        wait 1 gameframe
        <horse>:StandIdle
        afterword_saddle_up
        horse_thief_guard horse=<horse> stage=back
        horse_thief_mount horse=<horse>
    endif
    horse_thief_owner
    SetMapArrowTarget obj=m_horse_thief_owner
    MapArrowShow
    cm_objective text=str_m_horse_thief_back_goal
    begin
        m_horse_thief_owner:obj_getposition
        GetDistance objecta=<horse> posb=<pos>
        if (<dist_atob> < 400)
            break
        endif
        wait 5 gameframes
    repeat
    cm_objective text=str_m_horse_thief_talk_goal
    begin
        BlockUntilGoalPed name="THE RANCHER" node=m_horse_thief_owner side_mission=true
        m_horse_thief_owner:obj_getposition
        GetDistance objecta=<horse> posb=<pos>
        if (<dist_atob> < 600)
            break
        endif
        afterword_say start end with=m_horse_thief_owner who=m_horse_thief_owner text=str_m_horse_thief_say_4 words=5
    repeat
    killspawnedscript id=horse_thief_scripts
    afterword_say start with=m_horse_thief_owner who=m_horse_thief_owner text=str_m_horse_thief_say_1 words=5
    afterword_say with=m_horse_thief_owner who=hero text=str_m_horse_thief_say_2 words=5
    afterword_say end with=m_horse_thief_owner who=m_horse_thief_owner text=str_m_horse_thief_say_3 words=7
    cm_complete
endscript


// He gets away when he is 330 feet ahead for ten seconds.
script horse_thief_watch
    <late>=0
    begin
        wait 0.5 seconds
        // Measuring to someone who is gone crashes the game.
        if not IsAlive name=m_horse_thief_man
            return
        endif
        hero:obj_getposition
        GetDistance objecta=m_horse_thief_man posb=<pos>
        if (<dist_atob> > 4000)
            if (<late>=0)
                cm_objective text=str_m_horse_thief_far time=3
            endif
            <late>=(<late> + 1)
            if (<late>=20)
                spawnscriptlater Failmission params={ FailMessage=str_m_horse_thief_gone }
                return
            endif
        else
            <late>=0
        endif
    repeat
endscript


// Everything that must not die.
script horse_thief_guard
    <horse>:aiinfo_sethealth 1500
    spawnscriptlater FailIfDead params={ name=<horse> FailMessage=str_m_horse_thief_dead_horse stage=<stage> } id=horse_thief_scripts
endscript


script horse_thief_owner
    if not IsAlive name=m_horse_thief_owner
        Forced_create name=m_horse_thief_owner
        wait 1 gameframe
    endif
    m_horse_thief_owner:StandIdle
    spawnscriptlater FailIfDead params={ name=m_horse_thief_owner FailMessage=str_m_horse_thief_dead_man stage=back } id=horse_thief_scripts
endscript


// Until Colton sits on her.
script horse_thief_mount
    horse_thief_mark who=<horse> name=str_m_horse_thief_horse
    cm_objective text=str_m_horse_thief_mount_goal
    begin
        if hero:ride_getmountid
            if (<mountid>=<horse>)
                break
            endif
        endif
        wait 1 gameframe
    repeat
    <horse>:RemoveMarker
    MapArrowHide
endscript


script horse_thief_mark
    SetMapArrowTarget obj=<who>
    MapArrowShow
    <who>:Radar_ShowAs type=waypoint
    CreateMarker parent_id=<who> pedname=<name> no_modifier MissionType=side
endscript
