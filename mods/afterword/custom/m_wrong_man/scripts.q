// The Wrong Man: shoot the rope from the water tower, as in the Soapy mission (m_ss),
// and then keep the barber alive on his way to the tower.
m_wrong_man_checkpoints = {
    rope = {
        checkpoint
        text = str_m_wrong_man_rope
        restartnode = m_wrong_man_start
        zone = "z_dodge"
        run = wrong_man_rope
    }
    run = {
        checkpoint
        text = str_m_wrong_man_run
        restartnode = m_wrong_man_start
        zone = "z_dodge"
        run = wrong_man_run
    }
}
wrong_man_hangmen = [ m_wrong_man_hang_1 m_wrong_man_hang_2 m_wrong_man_hang_3 m_wrong_man_hang_4 ]
wrong_man_all = [
    m_wrong_man_hang_1 m_wrong_man_hang_2 m_wrong_man_hang_3 m_wrong_man_hang_4
    m_wrong_man_chase_1 m_wrong_man_chase_2 m_wrong_man_chase_3
    m_wrong_man_chase_4 m_wrong_man_chase_5 m_wrong_man_chase_6
    m_wrong_man_chase_7 m_wrong_man_chase_8 m_wrong_man_chase_9
]
// The barber's way to the tower, and how far along it he is.
wrong_man_way = [
    m_wrong_man_way_02 m_wrong_man_way_03 m_wrong_man_way_04 m_wrong_man_way_05 m_wrong_man_way_06
    m_wrong_man_way_07 m_wrong_man_way_08 m_wrong_man_way_09 m_wrong_man_way_10 m_wrong_man_way_11
    m_wrong_man_way_12 m_wrong_man_way_13 m_wrong_man_way_14 m_wrong_man_way_15
]
wrong_man_next = 0
// 1 once Colton has fired at all.
wrong_man_fired = 0
// 0: not to be shot yet, 1: he hangs from it, 2: shot.
wrong_man_rope_state = 0

script m_wrong_man_DEINIT
    custom_mission_deinit
    killspawnedscript id=wrong_man_scripts
    hide_mission_meter
    MapArrowHide
    EndMusicTrack
endscript


script wrong_man_rope
    killspawnedscript id=wrong_man_scripts
    change wrong_man_fired=0
    change wrong_man_rope_state=0
    animload_M_SS
    SS_ResetGallows
    wrong_man_create_barber
    m_wrong_man_barber:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=M_SS_Ped_Soapy_IdleTied weight=1 } ] }
    Forced_create name=M_SS_Rope_loose
    Forced_create name=M_SS_Rope_tight
    M_SS_Rope_tight:hide
    m_wrong_man_barber:obj_locktoobject objectname=M_SS_Rope_tight (0.0, -90.0, -5.0)
    wrong_man_create_hangmen
    cm_objective text=str_m_wrong_man_wait_goal
    spawnscriptlater wrong_man_wait_for_shot id=wrong_man_scripts
    // They don't wait once there is shooting.
    begin
        if (wrong_man_fired=1)
            break
        endif
        wait 0.1 seconds
    repeat 100
    m_wrong_man_hang_1:AI_GiveOrder name=Behavior_CustomAnim params={ anim=M_SS_Ped_RHG_Lever }
    wait 1 second
    SS_OpenGallows
    wait 0.1 seconds
    m_wrong_man_barber:obj_locktoobject objectname=M_SS_Rope_tight off
    m_wrong_man_barber:obj_locktoobject objectname=M_SS_Rope_tight (0.0, -100.0, 0.0)
    m_wrong_man_barber:AI_GiveOrder name=Behavior_CustomAnim params={ anim=M_SS_Ped_Soapy_Hang_Drop }
    kill name=M_SS_Rope_loose
    M_SS_Rope_tight:unhide
    Forced_create name=M_SS_Rope_shot_trigger
    M_SS_Rope_shot_trigger:obj_locktoobject objectname=M_SS_Rope_tight (0.0, 0.0, 0.0)
    cm_objective text=str_m_wrong_man_rope_goal
    change wrong_man_rope_state=1
    spawnscriptlater wrong_man_hanging id=wrong_man_scripts
    afterword_send peds=wrong_man_hangmen at=hero
    begin
        if (wrong_man_rope_state=2)
            break
        endif
        wait 1 gameframe
    repeat
    killspawnedscript id=wrong_man_scripts
    PlaySound SS_Rope_Break_And_Whip_01 vol=150
    m_wrong_man_barber:obj_locktoobject objectname=M_SS_Rope_tight off
    kill name=M_SS_Rope_tight
    Forced_create name=M_SS_Rope_shot
    m_wrong_man_barber:Enable_AI
    m_wrong_man_barber:StandIdle
    wait 0.1 seconds
    m_wrong_man_barber:AI_GiveOrder name=Behavior_CustomAnim params={ anim=M_SS_Ped_Soapy_Hang_Free } BlockUntilFinished
    kill name=M_SS_Rope_shot_trigger
endscript


script wrong_man_wait_for_shot
    BlockUntilEvent type=broadcast_shotfired details={ attacker=hero }
    change wrong_man_fired=1
endscript


script wrong_man_hanging
    wait 1 second
    m_wrong_man_barber:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=M_SS_Ped_Soapy_Hang_Struggle weight=1 } ] }
    wait 17 seconds
    if (wrong_man_rope_state=1)
        change wrong_man_rope_state=0
        m_wrong_man_barber:AI_GiveOrder name=Behavior_CustomAnim params={ anim=M_SS_Ped_Soapy_Hanged }
        wait 2 seconds
        spawnscriptlater Failmission params={ FailMessage=str_m_wrong_man_hanged }
    endif
endscript


// The rope calls this for whatever hits it.
script wrong_man_rope_hit
    if GotParam hit_type
        if (<hit_type>=gunshot_hit)
            if (wrong_man_rope_state=1)
                change wrong_man_rope_state=2
            endif
        endif
    endif
endscript


script wrong_man_run
    killspawnedscript id=wrong_man_scripts
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    wrong_man_create_barber
    m_wrong_man_barber:Teleport node=m_wrong_man_way_01
    m_wrong_man_barber:aiinfo_setinvincible off
    m_wrong_man_barber:aiinfo_sethealth 1500
    spawnscriptlater FailIfDead params={ name=m_wrong_man_barber FailMessage=str_m_wrong_man_dead stage=run } id=wrong_man_scripts
    set_mission_meter_target target=m_wrong_man_barber name=str_m_wrong_man_barber
    show_mission_meter
    cm_objective text=str_m_wrong_man_run_goal
    wrong_man_create_hangmen
    afterword_send peds=wrong_man_hangmen at=hero
    change wrong_man_next=0
    wrong_man_walk to=1
    wrong_man_chase peds=[ m_wrong_man_chase_1 m_wrong_man_chase_2 m_wrong_man_chase_3 ]
    wrong_man_walk to=4
    wrong_man_chase peds=[ m_wrong_man_chase_4 m_wrong_man_chase_5 m_wrong_man_chase_6 ]
    wrong_man_walk to=7
    wrong_man_chase peds=[ m_wrong_man_chase_7 m_wrong_man_chase_8 m_wrong_man_chase_9 ]
    wrong_man_walk to=13
    m_wrong_man_barber:StandIdle
    cm_objective text=str_m_wrong_man_rest_goal
    // Those who are left, also the ones from before.
    killspawnedscript id=custom_mission_arrows
    wrong_man_show_left
    afterword_send peds=wrong_man_all at=hero
    BlockUntilDead deathlist=wrong_man_all
    killspawnedscript id=wrong_man_scripts
    killspawnedscript id=custom_mission_arrows
    hide_mission_meter
    m_wrong_man_barber:aiinfo_setinvincible
    EndMusicTrack
    cm_objective text=str_m_wrong_man_talk_goal
    BlockUntilGoalPed name="THE BARBER" node=m_wrong_man_barber side_mission=true
    afterword_say start with=m_wrong_man_barber who=m_wrong_man_barber text=str_m_wrong_man_say_1 words=8
    afterword_say with=m_wrong_man_barber who=hero text=str_m_wrong_man_say_2 words=10
    afterword_say with=m_wrong_man_barber who=m_wrong_man_barber text=str_m_wrong_man_say_3 words=10
    afterword_say with=m_wrong_man_barber who=hero text=str_m_wrong_man_say_4 words=2
    afterword_say end with=m_wrong_man_barber who=m_wrong_man_barber text=str_m_wrong_man_say_5 words=9
    cm_complete
endscript


script wrong_man_create_barber
    if not IsAlive name=m_wrong_man_barber
        Forced_create name=m_wrong_man_barber
        wait 1 gameframe
    endif
    m_wrong_man_barber:aiinfo_setinvincible
endscript


script wrong_man_create_hangmen
    <index>=0
    begin
        <ped>=(wrong_man_hangmen [ <index> ])
        if not IsAlive name=<ped>
            Forced_create name=<ped>
            wait 1 gameframe
            <ped>:StandIdle
        endif
        <index>=(<index> + 1)
    repeat 4
endscript


script wrong_man_chase
    afterword_create peds=<peds>
    afterword_send peds=<peds> at=m_wrong_man_barber
endscript


// The barber walks on, until he has been at wrong_man_way [ to ]. A blow makes him forget
// where he was going, so he is told again whenever he doesn't get any closer.
script wrong_man_walk
    <still>=0
    wrong_man_go
    begin
        if (wrong_man_next > <to>)
            break
        endif
        GetNode (wrong_man_way [ wrong_man_next ])
        <there>=(<node>.pos)
        GetDistance objecta=m_wrong_man_barber posb=<there>
        if (<dist_atob> < 150)
            change wrong_man_next=(wrong_man_next + 1)
            <still>=0
        else
            <before>=<dist_atob>
            wait 1 seconds
            GetDistance objecta=m_wrong_man_barber posb=<there>
            if (<dist_atob> > (<before> - 20))
                <still>=(<still> + 1)
                wrong_man_go
            else
                <still>=0
            endif
            // Stuck on something, like a corner of the gallows, with nobody holding him.
            if (<still> > 4)
                wrong_man_alone
                if (<alone>=1)
                    m_wrong_man_barber:Teleport node=(wrong_man_way [ wrong_man_next ])
                endif
                <still>=0
            endif
        endif
    repeat
endscript


script wrong_man_go
    if IsAlive name=m_wrong_man_barber
        if (wrong_man_next < 14)
            m_wrong_man_barber:AI_GiveOrder name=Behavior_FollowPath params={ movement_desc=walk_fast waypoint=(wrong_man_way [ wrong_man_next ]) }
        endif
    endif
endscript


// lives=1 if he does. A body on the ground is still alive to IsAlive, with no health.
script wrong_man_lives
    <lives>=0
    if IsAlive name=<ped>
        <ped>:aiinfo_gethealth
        if (<health> > 0)
            <lives>=1
        endif
    endif
    return lives=<lives>
endscript


// alone=1 if none of the Red Hand is near the barber.
script wrong_man_alone
    <alone>=1
    GetArraySize wrong_man_all
    <index>=0
    begin
        <ped>=(wrong_man_all [ <index> ])
        wrong_man_lives ped=<ped>
        if (<lives>=1)
            GetDistance objecta=m_wrong_man_barber objectb=<ped>
            if (<dist_atob> < 200)
                <alone>=0
            endif
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    return alone=<alone>
endscript


// SetMapArrowGroup shows one at a time, and waits forever for one who is dead already.
script wrong_man_show_left
    GetArraySize wrong_man_all
    <index>=0
    begin
        <ped>=(wrong_man_all [ <index> ])
        wrong_man_lives ped=<ped>
        if (<lives>=1)
            <ped>:SetMapArrow type=mission_enemy
        endif
        <index>=(<index> + 1)
    repeat <array_size>
endscript
