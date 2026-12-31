// Outhouse Trouble: Jasper Finch sold a dozen maps to gold that isn't there, and hides in
// the outhouse at the mine from the men who bought them. The door has a meter. He has
// something to say about everything, but he doesn't come out until it's over.
m_outhouse_checkpoints = {
    first = {
        checkpoint
        text = str_m_outhouse_first
        restartnode = m_outhouse_start
        zone = "z_mine"
        run = outhouse_first
    }
    second = {
        checkpoint
        text = str_m_outhouse_second
        restartnode = m_outhouse_start_door
        zone = "z_mine"
        run = outhouse_second
    }
    third = {
        checkpoint
        text = str_m_outhouse_third
        restartnode = m_outhouse_start_door
        zone = "z_mine"
        run = outhouse_third
    }
}
outhouse_first_two = [ m_outhouse_first_1 m_outhouse_first_2 ]
outhouse_second_four = [ m_outhouse_second_1 m_outhouse_second_2 m_outhouse_second_3 m_outhouse_second_4 ]
outhouse_third_five = [ m_outhouse_third_1 m_outhouse_third_2 m_outhouse_third_3 m_outhouse_third_4 m_outhouse_big ]
// What Finch has already said in this stage.
outhouse_said_knock = 0
outhouse_said_break = 0
outhouse_noticed = 0
outhouse_end_shot = {
    lockto = world
    pos = (22700.0, -222.0, -22110.0)
    quat = (-0.012925, 0.876909, -0.023618)
    fov = 45.0
}

script m_outhouse_DEINIT
    custom_mission_deinit
    killspawnedscript id=outhouse_scripts
    hide_mission_meter
    EndMusicTrack
endscript


// They only have eyes for the door, until Colton gets close or shoots.
script outhouse_first
    outhouse_begin
    afterword_create peds=outhouse_first_two
    outhouse_to_kicking ped=m_outhouse_first_1
    m_outhouse_first_2:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
    cm_objective text=str_m_outhouse_first_goal
    spawnscriptlater outhouse_argue id=outhouse_talk
    spawnscriptlater outhouse_shot_heard id=outhouse_scripts
    begin
        wait 5 gameframes
        // A knife or an arrow makes no noise.
        if not outhouse_standing ped=m_outhouse_first_1
            break
        endif
        if not outhouse_standing ped=m_outhouse_first_2
            break
        endif
        GetDistance objecta=hero objectb=m_outhouse_first_1
        if ((<dist_atob> < 400) || (outhouse_noticed=1))
            break
        endif
    repeat
    killspawnedscript id=outhouse_talk
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    afterword_send peds=outhouse_first_two at=hero
    outhouse_line text=str_m_outhouse_say_5
    BlockUntilDead deathlist=outhouse_first_two
    wait 1 second
    outhouse_line text=str_m_outhouse_say_6
    wait 4 seconds
endscript


script outhouse_shot_heard
    BlockUntilEvent type=broadcast_shotfired details={ attacker=hero }
    change outhouse_noticed=1
endscript


script outhouse_argue
    wait 5 seconds
    outhouse_line who=m_outhouse_first_1 name=str_m_outhouse_buyer text=str_m_outhouse_say_1
    wait 4 seconds
    outhouse_line text=str_m_outhouse_say_2
    wait 4 seconds
    outhouse_line who=m_outhouse_first_2 name=str_m_outhouse_buyer text=str_m_outhouse_say_3
    wait 4 seconds
    outhouse_line text=str_m_outhouse_say_4
endscript


script outhouse_second
    outhouse_begin
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    outhouse_guard_door
    outhouse_line text=str_m_outhouse_say_7
    wait 4 seconds
    cm_objective text=str_m_outhouse_second_goal
    afterword_create peds=outhouse_second_four
    spawnscriptlater outhouse_to_door params={ ped=m_outhouse_second_1 door=m_outhouse_way_door_1 } id=outhouse_scripts
    spawnscriptlater outhouse_to_door params={ ped=m_outhouse_second_2 door=m_outhouse_way_door_2 } id=outhouse_scripts
    afterword_send peds=[ m_outhouse_second_3 m_outhouse_second_4 ] at=hero
    wait 6 seconds
    outhouse_line text=str_m_outhouse_say_8
    BlockUntilDead deathlist=outhouse_second_four
    wait 1 second
    outhouse_line who=hero name=str_m_outhouse_colton text=str_m_outhouse_say_9
    wait 4 seconds
    outhouse_line text=str_m_outhouse_say_10
    wait 4 seconds
endscript


script outhouse_third
    outhouse_begin
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    outhouse_guard_door
    outhouse_line text=str_m_outhouse_say_11
    wait 4 seconds
    cm_objective text=str_m_outhouse_third_goal
    afterword_create peds=outhouse_third_five
    m_outhouse_big:aiinfo_sethealth 1000
    spawnscriptlater outhouse_to_door params={ ped=m_outhouse_third_1 door=m_outhouse_way_door_1 } id=outhouse_scripts
    spawnscriptlater outhouse_to_door params={ ped=m_outhouse_third_2 door=m_outhouse_way_door_2 } id=outhouse_scripts
    spawnscriptlater outhouse_to_door params={ ped=m_outhouse_big door=m_outhouse_way_door_1 damage=3.0 pace=walk_fast } id=outhouse_scripts
    afterword_send peds=[ m_outhouse_third_3 m_outhouse_third_4 ] at=hero
    wait 5 seconds
    outhouse_line text=str_m_outhouse_say_12
    BlockUntilDead deathlist=outhouse_third_five
    killspawnedscript id=outhouse_scripts
    killspawnedscript id=custom_mission_arrows
    hide_mission_meter
    EndMusicTrack
    wait 2 seconds
    outhouse_come_out
    cm_complete
endscript


// He steps out while nobody can see how, and the men at the door are out of the way.
script outhouse_come_out
    fadetoblack on time=0.3 alpha=1
    wait 0.4 seconds
    kill name=m_outhouse_door
    Forced_create name=m_outhouse_door_open
    outhouse_clear peds=outhouse_first_two
    outhouse_clear peds=outhouse_second_four
    outhouse_clear peds=outhouse_third_five
    m_outhouse_finch:Teleport node=m_outhouse_way_door_1
    m_outhouse_finch:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
    hero:Teleport node=m_outhouse_start_door
    m_outhouse_finch:obj_setorientation dir=(1.0, 0.0, 0.0)
    hero:obj_setorientation dir=(-1.0, 0.0, 0.0)
    wait 0.5 seconds
    fadetoblack off time=0.3
    afterword_say start with=m_outhouse_finch who=m_outhouse_finch outhouse_end_shot text=str_m_outhouse_end_1 words=7
    afterword_say with=m_outhouse_finch who=hero text=str_m_outhouse_end_2 words=6
    afterword_say with=m_outhouse_finch who=m_outhouse_finch outhouse_end_shot text=str_m_outhouse_end_3 words=11
    afterword_say with=m_outhouse_finch who=hero text=str_m_outhouse_end_4 words=5
    afterword_say with=m_outhouse_finch who=m_outhouse_finch outhouse_end_shot text=str_m_outhouse_end_5 words=11
    afterword_say end with=m_outhouse_finch who=hero text=str_m_outhouse_end_6 words=6
endscript


script outhouse_clear
    GetArraySize <peds>
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        if IsCreated <ped>
            kill name=<ped>
        endif
        <index>=(<index> + 1)
    repeat <array_size>
endscript


script outhouse_begin
    killspawnedscript id=outhouse_scripts
    killspawnedscript id=outhouse_talk
    change outhouse_noticed=0
    change outhouse_said_knock=0
    change outhouse_said_break=0
    if not IsAlive name=m_outhouse_finch
        Forced_create name=m_outhouse_finch
        wait 1 gameframe
    endif
    m_outhouse_finch:aiinfo_setinvincible
    m_outhouse_finch:StandIdle
endscript


// The door holds as long as the meter isn't empty.
script outhouse_guard_door
    Create_mission_meter_placeholder health=100 name=str_m_outhouse_door
    show_mission_meter
    spawnscriptlater outhouse_watch_door id=outhouse_scripts
endscript


script outhouse_watch_door
    begin
        wait 10 gameframes
        mission_meter_gethealth
        if (<health> < 1)
            spawnscriptlater Failmission params={ FailMessage=str_m_outhouse_broken }
            break
        endif
        if ((<health> < 40) && (outhouse_said_break=0))
            change outhouse_said_break=1
            outhouse_line text=str_m_outhouse_say_14
        endif
    repeat
endscript


// Straight to the door, whoever shoots at him, and then he kicks it in.
script outhouse_to_door damage=1.2 pace=run_fast
    <ped>:AI_GiveOrder name=Behavior_FollowPath params={ movement_desc=<pace> waypoint=<door> }
    GetNode <door>
    <there>=(<node>.pos)
    begin
        wait 10 gameframes
        if not outhouse_standing ped=<ped>
            return
        endif
        GetDistance objecta=<ped> posb=<there>
        if (<dist_atob> < 70)
            break
        endif
    repeat
    outhouse_to_kicking ped=<ped>
    begin
        wait 0.5 seconds
        if not outhouse_standing ped=<ped>
            return
        endif
        mission_meter_damage damage=<damage>
        if (outhouse_said_knock=0)
            change outhouse_said_knock=1
            outhouse_line text=str_m_outhouse_say_13
        endif
    repeat
endscript


script outhouse_standing
    if not IsAlive name=<ped>
        return false
    endif
    if Ai_IsDead name=<ped>
        return false
    endif
    return true
endscript


script outhouse_to_kicking
    <ped>:obj_setorientation dir=(-1.0, 0.0, 0.0)
    <ped>:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=M_SS_Ped_RHG_Kick weight=1 } ] }
endscript


// A line while the game goes on.
script outhouse_line who=m_outhouse_finch name=str_m_outhouse_finch
    spawnscriptlater HUD_objective_dialog params={ character_name=<name> text=<text> Speaker=<who> wait_time=3 }
endscript
