// In Your Name, after Brush Fire in the PSP game: Seth's men hold a rancher's family, and
// say they are Colton White's.
m_in_your_name_checkpoints = {
    hunt = { checkpoint text=str_m_in_your_name_hunt restartnode=m_in_your_name_start_poster zone="z_dodge" run=name_hunt }
    girls = { checkpoint text=str_m_in_your_name_girls restartnode=m_in_your_name_start zone="z_ranch" run=name_girls }
    house = { checkpoint text=str_m_in_your_name_house restartnode=m_in_your_name_start_house zone="z_ranch" run=name_house }
    ride = { checkpoint text=str_m_in_your_name_ride restartnode=m_in_your_name_start_tree zone="z_ranch" run=name_ride }
    tree = { checkpoint text=str_m_in_your_name_tree restartnode=m_in_your_name_start_fight zone="z_dodgeskirts" run=name_tree }
    horse = { checkpoint text=str_m_in_your_name_horse restartnode=m_in_your_name_start_horse zone="z_dodgeskirts" run=name_horse }
    home = { checkpoint text=str_m_in_your_name_home restartnode=m_in_your_name_start_home zone="z_dodgeskirts" run=name_home }
    again = { checkpoint text=str_m_in_your_name_again restartnode=m_in_your_name_start_again zone="z_ranch" run=name_again }
}
// Seconds until they hang her: on the way there, and once Colton is there.
name_ride_time = 80
name_hang_time = 75
name_girls_free = 0
// What is left of the farmhouse, and what a whiskey bomb on it takes.
name_house_left = 100
name_bomb = 2
name_way_next = 0
name_guards_1 = [ m_in_your_name_guard_11 m_in_your_name_guard_12 m_in_your_name_guard_13 m_in_your_name_guard_14 ]
name_guards_2 = [ m_in_your_name_guard_21 m_in_your_name_guard_22 m_in_your_name_guard_23 ]
name_guards_3 = [ m_in_your_name_guard_31 m_in_your_name_guard_32 m_in_your_name_guard_33 ]
name_hangmen = [
    m_in_your_name_hang_1 m_in_your_name_hang_2 m_in_your_name_hang_3 m_in_your_name_hang_4
    m_in_your_name_hang_5 m_in_your_name_hang_6 m_in_your_name_hang_7
]
name_north = {
    wall=m_in_your_name_wall_north
    bombers=[ m_in_your_name_bomber_a1 m_in_your_name_bomber_a2 m_in_your_name_bomber_a3 ]
    spots=[ m_in_your_name_throw_a1 m_in_your_name_throw_a2 m_in_your_name_throw_a3 ]
    guns=[ m_in_your_name_gun_a1 m_in_your_name_gun_a2 ]
    all=[ m_in_your_name_bomber_a1 m_in_your_name_bomber_a2 m_in_your_name_bomber_a3 m_in_your_name_gun_a1 m_in_your_name_gun_a2 ]
}
name_west = {
    wall=m_in_your_name_wall_west
    bombers=[ m_in_your_name_bomber_b1 m_in_your_name_bomber_b2 m_in_your_name_bomber_b3 ]
    spots=[ m_in_your_name_throw_b1 m_in_your_name_throw_b2 m_in_your_name_throw_b3 ]
    guns=[ m_in_your_name_gun_b1 m_in_your_name_gun_b2 ]
    all=[ m_in_your_name_bomber_b1 m_in_your_name_bomber_b2 m_in_your_name_bomber_b3 m_in_your_name_gun_b1 m_in_your_name_gun_b2 ]
}
name_east = {
    wall=m_in_your_name_wall_east
    bombers=[ m_in_your_name_bomber_c1 m_in_your_name_bomber_c2 m_in_your_name_bomber_c3 ]
    spots=[ m_in_your_name_throw_c1 m_in_your_name_throw_c2 m_in_your_name_throw_c3 ]
    guns=[ m_in_your_name_gun_c1 m_in_your_name_gun_c2 ]
    all=[ m_in_your_name_bomber_c1 m_in_your_name_bomber_c2 m_in_your_name_bomber_c3 m_in_your_name_gun_c1 m_in_your_name_gun_c2 ]
}
name_way = [
    m_in_your_name_way_01 m_in_your_name_way_02 m_in_your_name_way_03 m_in_your_name_way_04 m_in_your_name_way_05 m_in_your_name_way_06
    m_in_your_name_way_07 m_in_your_name_way_08 m_in_your_name_way_09 m_in_your_name_way_10 m_in_your_name_way_11 m_in_your_name_way_12
    m_in_your_name_way_13 m_in_your_name_way_14 m_in_your_name_way_15 m_in_your_name_way_16 m_in_your_name_way_17
]
name_last_way = 16
name_chasers = [
    { ped=m_in_your_name_chase_1 horse=m_in_your_name_chase_horse_1 }
    { ped=m_in_your_name_chase_2 horse=m_in_your_name_chase_horse_2 }
    { ped=m_in_your_name_chase_3 horse=m_in_your_name_chase_horse_3 }
]
name_blockers = [ m_in_your_name_block_1 m_in_your_name_block_2 m_in_your_name_block_3 ]
name_front = [
    { ped=m_in_your_name_front_1 horse=m_in_your_name_front_horse_1 }
    { ped=m_in_your_name_front_2 horse=m_in_your_name_front_horse_2 }
    { ped=m_in_your_name_front_3 horse=m_in_your_name_front_horse_3 }
]

name_shot_tree = { lockto=world pos=(42330.0, -1270.0, -7560.0) quat=(0.036254, -0.825219, -0.053318) fov=60.0 }
name_shot_wife = { lockto=world pos=(42600.0, -1240.0, -7730.0) quat=(-0.025622, -0.576340, 0.018083) fov=45.0 }
name_shot_boss = { lockto=world pos=(42660.0, -1262.0, -7780.0) quat=(-0.015010, 0.937007, -0.040577) fov=45.0 }
name_shot_rancher = { lockto=world pos=(27425.0, -262.0, 95.0) quat=(-0.051295, -0.117344, 0.006069) fov=45.0 }
name_shot_girl = { lockto=world pos=(27500.0, -262.0, 160.0) quat=(-0.059202, -0.301932, 0.018790) fov=45.0 }
name_shot_colton = { lockto=world pos=(27585.0, -262.0, 235.0) quat=(-0.015252, 0.946685, -0.045321) fov=45.0 }
name_shot_soldier = { lockto=world pos=(27508.0, -262.0, 548.0) quat=(-0.186673, -0.431646, 0.091801) fov=55.0 }
name_shot_end = { lockto=world pos=(27535.0, -264.0, 690.0) quat=(-0.058122, 0.364804, -0.022824) fov=42.0 }
name_shot_last = { lockto=world pos=(27585.0, -262.0, 730.0) quat=(-0.009725, 0.941970, -0.027392) fov=42.0 }
name_shot_wide = { lockto=world pos=(27400.0, -245.0, 480.0) quat=(-0.098629, -0.367729, 0.039258) fov=60.0 }

script m_in_your_name_DEINIT
    custom_mission_deinit
    killspawnedscript id=name_scripts
    killspawnedscript name=pex_timer
    hide_mission_meter
    MapArrowHide
    EndMusicTrack
endscript


// The evening sky, but not as dark as the game's own evening.
script name_sunset
    Set_Current_Time time=evening
    TODManager_SetTempTOD { (tod_manager_default_afternoon) } transition_length=0
endscript


// --- The hunt for Colton White

// From the poster to the ranch, as for any other bounty.
script name_hunt
    name_sunset
    afterword_saddle_up
    SetMapArrowTarget node=m_in_your_name_start
    MapArrowShow
    name_line who=hero name=str_m_in_your_name_colton text=str_m_in_your_name_say_0
    spawnscriptlater name_goal_later params={ text=str_m_in_your_name_hunt_goal } id=name_scripts
    GetNode m_in_your_name_start
    <there>=(<node>.pos)
    begin
        GetDistance objecta=hero posb=<there>
        if (<dist_atob> < 900)
            break
        endif
        wait 10 gameframes
    repeat
    killspawnedscript id=name_scripts
    MapArrowHide
endscript


// --- The daughters

// Any order. The rancher takes Colton for the man who took them, until one of them has
// told him.
script name_girls
    name_sunset
    change name_girls_free=0
    Forced_create name=m_in_your_name_rancher
    name_make peds=[ m_in_your_name_girl_1 m_in_your_name_girl_2 m_in_your_name_girl_3 ]
    m_in_your_name_rancher:aiinfo_setinvincible
    m_in_your_name_rancher:agent_initfactions faction_set=faction_generic_enemy
    m_in_your_name_rancher:AI_GiveOrder name=Behavior_AutoFire params={ object=hero }
    spawnscriptlater name_girl params={ girl=m_in_your_name_girl_1 use=m_in_your_name_girl_use_1 peds=name_guards_1 name=str_m_in_your_name_girl_1 } id=name_scripts
    spawnscriptlater name_girl params={ girl=m_in_your_name_girl_2 use=m_in_your_name_girl_use_2 peds=name_guards_2 name=str_m_in_your_name_girl_2 } id=name_scripts
    spawnscriptlater name_girl params={ girl=m_in_your_name_girl_3 use=m_in_your_name_girl_use_3 peds=name_guards_3 name=str_m_in_your_name_girl_3 } id=name_scripts
    name_line who=m_in_your_name_rancher name=str_m_in_your_name_rancher text=str_m_in_your_name_say_1
    wait 5.5 seconds
    cm_objective text=str_m_in_your_name_girls_goal
    begin
        if (name_girls_free > 2)
            break
        endif
        wait 10 gameframes
    repeat
    wait 4 seconds
endscript


script name_girl
    <girl>:aiinfo_setinvincible
    <girl>:aiinfo_disablecanbetakenhostage
    <girl>:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_F_Cower weight=1 } ] }
    <girl>:SetMapArrow type=mission
    name_make peds=<peds>
    begin
        GetDistance objecta=hero objectb=<girl>
        if (<dist_atob> < 1500)
            break
        endif
        wait 10 gameframes
    repeat
    afterword_send peds=<peds> at=hero
    BlockUntilDead deathlist=<peds>
    <use>:blockuntilaction action=str_m_in_your_name_untie
    change name_girls_free=(name_girls_free + 1)
    if (name_girls_free=1)
        name_line who=<girl> name=<name> text=str_m_in_your_name_say_2
        spawnscriptlater name_truce params={ girl=<girl> } id=name_scripts
        cm_objective text=str_m_in_your_name_two_left
    else
        name_line who=<girl> name=<name> text=str_m_in_your_name_say_4 time=3
        if (name_girls_free=2)
            cm_objective text=str_m_in_your_name_one_left
        endif
    endif
    name_run who=<girl> to=m_in_your_name_door
endscript


// She runs into the house.
script name_run tries=20
    GetNode <to>
    <there>=(<node>.pos)
    begin
        if not IsAlive name=<who>
            return
        endif
        <who>:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=<to> movement_desc={ movement=run_fast } }
        wait 1.5 seconds
        if not IsAlive name=<who>
            return
        endif
        GetDistance objecta=<who> posb=<there>
        if (<dist_atob> < 120)
            break
        endif
    repeat <tries>
    kill name=<who>
endscript


// When she is there, or after half a minute if something is in her way.
script name_truce
    begin
        if not IsAlive name=<girl>
            break
        endif
        GetDistance objecta=<girl> objectb=m_in_your_name_rancher
        if (<dist_atob> < 700)
            break
        endif
        wait 10 gameframes
    repeat 180
    m_in_your_name_rancher:agent_initfactions faction_set=faction_generic_friend
    m_in_your_name_rancher:StandIdle
    name_line who=m_in_your_name_rancher name=str_m_in_your_name_rancher text=str_m_in_your_name_say_3
endscript


// --- The farmhouse

script name_house
    name_sunset
    killspawnedscript id=name_scripts
    name_gone peds=[ m_in_your_name_girl_1 m_in_your_name_girl_2 m_in_your_name_girl_3 ]
    name_rancher_here
    m_in_your_name_rancher:aiinfo_setinvincible
    m_in_your_name_rancher:AI_GiveOrder name=Style_Balanced
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    name_line who=m_in_your_name_rancher name=str_m_in_your_name_rancher text=str_m_in_your_name_say_5
    name_house_meter
    spawnscriptlater name_goal_later params={ text=str_m_in_your_name_house_goal } id=name_scripts
    name_attack side=name_north
    name_attack side=name_west
    name_attack side=name_east
    killspawnedscript id=name_scripts
    hide_mission_meter
    EndMusicTrack
    wait 1.5 seconds
    fadetoblack on time=0.4 alpha=1
    wait 0.5 seconds
    name_off_horse
    name_gone peds=[ m_in_your_name_rancher ]
    Forced_create name=m_in_your_name_rancher
    Forced_create name=m_in_your_name_girl_3
    wait 2 gameframes
    m_in_your_name_rancher:aiinfo_setinvincible
    m_in_your_name_girl_3:aiinfo_setinvincible
    name_talk who=m_in_your_name_rancher
    hero:Teleport node=m_in_your_name_colton_talk orient
    m_in_your_name_girl_3:Teleport node=m_in_your_name_girl_talk orient
    m_in_your_name_girl_3:StandIdle
    wait 0.5 seconds
    fadetoblack off time=0.5
    afterword_say start with=m_in_your_name_girl_3 who=m_in_your_name_girl_3 name_shot_girl text=str_m_in_your_name_say_6 words=10
    afterword_say with=m_in_your_name_girl_3 who=hero name_shot_colton text=str_m_in_your_name_say_7 words=3
    afterword_say with=m_in_your_name_girl_3 who=m_in_your_name_rancher name_shot_rancher text=str_m_in_your_name_say_8 words=11
    name_tree_scene
endscript


script name_goal_later
    wait 5.5 seconds
    cm_objective text=<text>
endscript


script name_house_meter
    change name_house_left=100
    Create_mission_meter_placeholder health=100 name=str_m_in_your_name_meter
    show_mission_meter
    spawnscriptlater name_house_burns id=name_scripts
endscript


// Every whiskey bomb that breaks on or close to the farmhouse.
script name_house_burns
    begin
        BlockUntilEvent type=broadcast_molotovexplosion
        <where>=(<data>.position)
        GetDistance posa=(27050.0, -300.0, 760.0) posb=<where>
        if (<dist_atob> < 620)
            change name_house_left=(name_house_left - name_bomb)
            mission_meter_damage damage=name_bomb
            if (name_house_left < 1)
                spawnscriptlater Failmission params={ FailMessage=str_m_in_your_name_burned }
                block
            endif
        endif
    repeat
endscript


// One side at a time: three with whiskey bombs for the house, two with guns for Colton.
script name_attack
    <all>=(<side>.all)
    spawnscriptlater name_target params={ who=(<side>.wall) } id=name_scripts
    name_make peds=<all>
    <guns>=(<side>.guns)
    afterword_send peds=<guns> at=hero
    <bombers>=(<side>.bombers)
    <spots>=(<side>.spots)
    <index>=0
    begin
        spawnscriptlater name_bomber params={ ped=(<bombers> [ <index> ]) spot=(<spots> [ <index> ]) wall=(<side>.wall) } id=name_scripts
        <index>=(<index> + 1)
    repeat 3
    killspawnedscript id=custom_mission_arrows
    spawnscriptlater SetMapArrowGroup params={ group=<all> } id=custom_mission_arrows
    BlockUntilDead deathlist=<all>
    killspawnedscript id=custom_mission_arrows
endscript


// What they throw at: someone at the wall whom nobody sees and nothing hurts.
script name_target
    if not IsAlive name=<who>
        Forced_create name=<who>
        wait 1 gameframe
    endif
    <who>:hide
    <who>:aiinfo_setinvincible
    <who>:aiinfo_disablecanbetakenhostage
    GetNode <who>
    <pos>=(<node>.pos)
    begin
        if not IsAlive name=<who>
            break
        endif
        <who>:obj_setposition position=<pos>
        wait 1 gameframe
    repeat
endscript


// Runs up to where he can throw, and keeps throwing.
script name_bomber
    GetNode <spot>
    <there>=(<node>.pos)
    <ped>:AI_GiveOrder name=Behavior_MoveToAndStopInDirection params={ waypoint=<spot> movement_desc={ movement=run_fast } }
    begin
        if not IsAlive name=<ped>
            return
        endif
        GetDistance objecta=<ped> posb=<there>
        if (<dist_atob> < 100)
            break
        endif
        wait 10 gameframes
    repeat 90
    if IsAlive name=<ped>
        <ped>:AI_GiveOrder name=Behavior_AutoFire params={ object=<wall> }
    endif
endscript


script name_rancher_here
    if not IsAlive name=m_in_your_name_rancher
        Forced_create name=m_in_your_name_rancher
        wait 1 gameframe
    endif
    m_in_your_name_rancher:agent_initfactions faction_set=faction_generic_friend
endscript


// --- The tree

script name_tree_scene
    fadetoblack on time=0.4 alpha=1
    wait 0.5 seconds
    name_gone peds=[ m_in_your_name_rancher m_in_your_name_girl_3 ]
    hero:hide
    // It is too far from the ranch to be there already.
    name_jump zone="z_dodgeskirts" node=m_in_your_name_look
    name_wife_tied
    name_make peds=name_hangmen
    name_calm peds=name_hangmen
    name_talk who=m_in_your_name_hang_1
    wait 0.5 seconds
    fadetoblack off time=0.5
    BlockWithSimpleCutscene start targetid=m_in_your_name_wife name_shot_tree frames=150 dont_wait_for_stream donthideplayer
    afterword_say with=m_in_your_name_wife who=m_in_your_name_hang_1 name_shot_boss text=str_m_in_your_name_say_9 words=10
    afterword_say with=m_in_your_name_wife who=m_in_your_name_wife name_shot_wife text=str_m_in_your_name_say_10 words=10
    fadetoblack on time=0.3 alpha=1
    BlockWithSimpleCutscene end targetid=m_in_your_name_wife name_shot_wife frames=30 dont_wait_for_stream donthideplayer
    killspawnedscript name=name_pin
    name_gone peds=name_hangmen
    name_gone peds=[ m_in_your_name_wife ]
    name_jump zone="z_ranch" node=m_in_your_name_start_tree
    hero:unhide
    skatercam0:aimcamera_reset
    wait 0.5 seconds
    fadetoblack off time=0.4 no_wait
endscript


// Colton to a node in another area, behind a black screen.
script name_jump
    BlockPakSceneSetting on
    Force_Zone_Load zone=<zone>
    wait 2 gameframes
    parsenodearray block
    wait 2 gameframes
    hero:Teleport node=<node> orient
    BlockPakSceneSetting off
    wait 1 second
endscript


// On the box, with the rope around her neck. She stays there whatever pushes her.
script name_wife_tied
    if not IsAlive name=m_in_your_name_wife
        Forced_create name=m_in_your_name_wife
        wait 1 gameframe
    endif
    m_in_your_name_wife:aiinfo_setinvincible
    m_in_your_name_wife:aiinfo_disablecanbetakenhostage
    m_in_your_name_wife:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=M_SS_Ped_Soapy_IdleTied weight=1 } ] }
    spawnscriptlater name_pin id=name_scripts
endscript


script name_pin
    GetNode m_in_your_name_wife
    <pos>=(<node>.pos + (0.0, 29.0, 0.0))
    begin
        if not IsAlive name=m_in_your_name_wife
            break
        endif
        m_in_your_name_wife:obj_setposition position=<pos>
        wait 1 gameframe
    repeat
endscript


script name_ride
    name_sunset
    killspawnedscript id=name_scripts
    afterword_saddle_up
    StartMusicTrack track="music\vag\songs\R3Resistance" loop
    SetMapArrowTarget node=m_in_your_name_wife_use
    MapArrowShow
    cm_objective text=str_m_in_your_name_ride_goal
    spawnscriptlater pex_timer params={ time=name_ride_time fail_message=str_m_in_your_name_hanged title=str_m_in_your_name_time } id=name_scripts
    name_reach node=m_in_your_name_wife_use near=1750
    killspawnedscript name=pex_timer
    hide_mission_meter
endscript


script name_tree
    name_sunset
    killspawnedscript id=name_scripts
    StartMusicTrack track="music\vag\songs\R3Resistance" loop
    name_wife_tied
    name_make peds=name_hangmen
    afterword_send peds=name_hangmen at=hero
    killspawnedscript id=custom_mission_arrows
    spawnscriptlater SetMapArrowGroup params={ group=name_hangmen } id=custom_mission_arrows
    cm_objective text=str_m_in_your_name_tree_goal
    spawnscriptlater pex_timer params={ time=name_hang_time fail_message=str_m_in_your_name_hanged title=str_m_in_your_name_time } id=name_scripts
    BlockUntilDead deathlist=name_hangmen
    killspawnedscript id=custom_mission_arrows
    killspawnedscript name=pex_timer
    hide_mission_meter
    EndMusicTrack
    SetMapArrowTarget node=m_in_your_name_wife_use
    MapArrowShow
    cm_objective text=str_m_in_your_name_cut_goal
    m_in_your_name_wife_use:blockuntilaction action=str_m_in_your_name_cut
    MapArrowHide
    fadetoblack on time=0.3 alpha=1
    wait 0.4 seconds
    killspawnedscript name=name_pin
    name_off_horse
    name_wife_down
    hero:Teleport node=m_in_your_name_start_horse orient
    wait 0.5 seconds
    fadetoblack off time=0.4
    name_talk who=m_in_your_name_wife
    afterword_say start with=m_in_your_name_wife who=m_in_your_name_wife text=str_m_in_your_name_say_11 words=2
    afterword_say with=m_in_your_name_wife who=hero text=str_m_in_your_name_say_12 words=6
    afterword_say end with=m_in_your_name_wife who=m_in_your_name_wife text=str_m_in_your_name_say_13 words=8
endscript


script name_wife_down
    name_gone peds=[ m_in_your_name_wife ]
    Forced_create name=m_in_your_name_wife
    wait 1 gameframe
    m_in_your_name_wife:aiinfo_setinvincible
    m_in_your_name_wife:aiinfo_disablecanbetakenhostage
    m_in_your_name_wife:Teleport node=m_in_your_name_wife_down orient
    m_in_your_name_wife:StandIdle
    kill name=m_in_your_name_rope
endscript


// One of their horses is still there.
script name_horse
    name_sunset
    killspawnedscript id=name_scripts
    name_wife_down
    Forced_create name=m_in_your_name_horse
    wait 1 gameframe
    m_in_your_name_horse:aiinfo_setinvincible
    SetMapArrowTarget node=m_in_your_name_horse
    MapArrowShow
    cm_objective text=str_m_in_your_name_horse_goal
    begin
        GetDistance objecta=m_in_your_name_horse objectb=m_in_your_name_wife
        if (<dist_atob> < 330)
            break
        endif
        GetDistance objecta=hero objectb=m_in_your_name_horse
        if (<dist_atob> < 60)
            SetMapArrowTarget node=m_in_your_name_wife
        else
            SetMapArrowTarget node=m_in_your_name_horse
        endif
        wait 10 gameframes
    repeat
    MapArrowHide
    fadetoblack on time=0.4 alpha=1
    wait 0.5 seconds
    name_off_horse
    name_gone peds=[ m_in_your_name_horse m_in_your_name_wife ]
    hero:Teleport node=m_in_your_name_start_home orient
endscript


// --- The way home

script name_home
    name_sunset
    killspawnedscript id=name_scripts
    kill name=m_in_your_name_rope
    afterword_saddle_up
    name_gone peds=[ m_in_your_name_wife m_in_your_name_horse ]
    Forced_CreateOnHorse name=m_in_your_name_wife horse=m_in_your_name_horse
    wait 2 gameframes
    m_in_your_name_horse:aiinfo_setinvincible
    m_in_your_name_wife:aiinfo_disablecanbetakenhostage
    skatercam0:aimcamera_reset
    fadetoblack off time=0.4 no_wait
    set_mission_meter_target target=m_in_your_name_wife name=str_m_in_your_name_wife
    show_mission_meter
    spawnscriptlater FailIfDead params={ name=m_in_your_name_wife FailMessage=str_m_in_your_name_wife_dead stage=home } id=name_scripts
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    SetMapArrowTarget obj=m_in_your_name_wife
    MapArrowShow
    cm_objective text=str_m_in_your_name_home_goal
    change name_way_next=0
    spawnscriptlater name_wife_rides id=name_scripts
    spawnscriptlater name_ambush id=name_scripts
    begin
        if (name_way_next > name_last_way)
            break
        endif
        wait 10 gameframes
    repeat
    begin
        GetDistance objecta=hero objectb=m_in_your_name_wife
        if (<dist_atob> < 900)
            break
        endif
        wait 10 gameframes
    repeat
    killspawnedscript id=name_scripts
    MapArrowHide
    hide_mission_meter
    fadetoblack on time=0.4 alpha=1
    wait 0.5 seconds
    name_off_horse
    name_gone_riders riders=name_chasers
    name_gone_riders riders=name_front
    name_gone peds=name_blockers
    name_gone peds=[ m_in_your_name_wife m_in_your_name_horse ]
    hero:Teleport node=m_in_your_name_start_again orient
endscript


// From one waypoint to the next. She waits when Colton is far behind.
script name_wife_rides
    <waits>=0
    <again>=0
    begin
        if not IsAlive name=m_in_your_name_wife
            break
        endif
        GetNode (name_way [ name_way_next ])
        <there>=(<node>.pos)
        GetDistance objecta=m_in_your_name_wife posb=<there>
        if (<dist_atob> < 330)
            change name_way_next=(name_way_next + 1)
            <again>=0
            if (name_way_next > name_last_way)
                m_in_your_name_wife:StandIdle
                break
            endif
        endif
        GetDistance objecta=hero objectb=m_in_your_name_wife
        if (<dist_atob> > 1800)
            if (<waits>=0)
                <waits>=1
                m_in_your_name_wife:StandIdle
                cm_objective text=str_m_in_your_name_wait
            endif
        else
            if (<waits>=1)
                if (<dist_atob> < 1200)
                    <waits>=0
                    <again>=0
                endif
            endif
            if (<waits>=0)
                // Said again now and then: a shot makes her forget it.
                if (<again>=0)
                    <again>=12
                    m_in_your_name_wife:AI_GiveOrder name=Behavior_FollowPath params={ waypoint=(name_way [ name_way_next ]) movement_desc={ speed=26 point_arrival_distance=250.0 arrival_distance=250.0 } }
                endif
                <again>=(<again> - 1)
            endif
        endif
        wait 15 gameframes
    repeat
endscript


script name_ambush
    wait 6 seconds
    name_line who=m_in_your_name_wife name=str_m_in_your_name_wife text=str_m_in_your_name_say_14 time=3
    name_riders riders=name_chasers from=m_in_your_name_way_01
    name_until_way way=2
    name_make peds=name_blockers
    name_shoot_both peds=name_blockers
    name_until_way way=3
    name_line who=m_in_your_name_wife name=str_m_in_your_name_wife text=str_m_in_your_name_say_15 time=3
    name_until_way way=8
    name_riders riders=name_front from=m_in_your_name_way_12
endscript


script name_until_way
    begin
        if (name_way_next > <way>)
            break
        endif
        wait 10 gameframes
    repeat
endscript


script name_shoot_both
    GetArraySize <peds>
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        if IsAlive name=<ped>
            <ped>:AI_GiveOrder name=Style_Aggressive params={ threats=[ { name=hero init_danger=20000 min_danger=10000 } { name=m_in_your_name_wife init_danger=10000 min_danger=10000 } ] }
            <ped>:SetMapArrow type=mission_enemy
        endif
        <index>=(<index> + 1)
    repeat <array_size>
endscript


script name_riders
    GetArraySize <riders>
    <index>=0
    begin
        <man>=(<riders> [ <index> ])
        <ped>=(<man>.ped)
        Forced_CreateOnHorse name=<ped> horse=(<man>.horse)
        wait 1 gameframe
        <ped>:SetMapArrow type=mission_enemy
        <ped>:AI_GiveOrder name=Style_FollowPathCombat params={ waypoint=<from> movement_desc={ speed=34 point_arrival_distance=250.0 arrival_distance=250.0 } on_foot_behavior_id=Style_Aggressive threats=[ { name=hero init_danger=20000 min_danger=10000 } { name=m_in_your_name_wife init_danger=10000 min_danger=10000 } ] }
        <index>=(<index> + 1)
        wait 0.7 seconds
    repeat <array_size>
endscript


script name_gone_riders
    GetArraySize <riders>
    <index>=0
    begin
        <man>=(<riders> [ <index> ])
        name_gone_one name=(<man>.ped)
        name_gone_one name=(<man>.horse)
        <index>=(<index> + 1)
    repeat <array_size>
endscript


// --- The farmhouse again

// This time he can be killed too. They come from two sides at once.
script name_again
    name_sunset
    killspawnedscript id=name_scripts
    name_rancher_here
    name_wife_down
    m_in_your_name_wife:Teleport node=m_in_your_name_girl_talk orient
    skatercam0:aimcamera_reset
    fadetoblack off time=0.4 no_wait
    spawnscriptlater name_run params={ who=m_in_your_name_wife to=m_in_your_name_door } id=name_scripts
    StartMusicTrack track="music\vag\songs\R3Resistance" loop
    name_line who=m_in_your_name_rancher name=str_m_in_your_name_rancher text=str_m_in_your_name_say_16
    name_house_meter
    set_mission_meter_target index=1 target=m_in_your_name_rancher name=str_m_in_your_name_rancher
    show_mission_meter index=1
    spawnscriptlater FailIfDead params={ name=m_in_your_name_rancher FailMessage=str_m_in_your_name_rancher_dead stage=again } id=name_scripts
    m_in_your_name_rancher:AI_GiveOrder name=Style_Balanced
    spawnscriptlater name_goal_later params={ text=str_m_in_your_name_again_goal } id=name_scripts
    name_attack side=name_east
    spawnscriptlater name_attack params={ side=name_north } id=name_scripts
    wait 6 seconds
    name_make peds=(name_west.all)
    name_attack side=name_west
    BlockUntilDead deathlist=(name_north.all)
    killspawnedscript id=name_scripts
    killspawnedscript id=custom_mission_arrows
    m_in_your_name_rancher:aiinfo_setinvincible
    hide_mission_meter
    EndMusicTrack
    wait 1.5 seconds
    name_end_scene
    // The success window stops the game, and with it the fade.
    wait 0.6 seconds
    cm_complete
endscript


// One of them is still alive, against the fence: the guard from the Night Train.
// Under the soldier by the fence.
script name_blood
    m_in_your_name_soldier:obj_getposition
    <drop>=(0.0, -200.0, 0.0)
    SpawnTextureSplat size=74 start_pos=(<pos> + (-14.0, 32.0, 6.0)) end_pos=(<pos> + <drop>) BloodSplatter_Splat_Params lifetime=120
    SpawnTextureSplat size=52 start_pos=(<pos> + (-34.0, 32.0, -12.0)) end_pos=(<pos> + (-34.0, 0.0, -12.0) + <drop>) BloodSplatter_Splat_Params lifetime=120
    SpawnTextureSplat size=36 start_pos=(<pos> + (-26.0, 32.0, 30.0)) end_pos=(<pos> + (-26.0, 0.0, 30.0) + <drop>) BloodSplatter_Splat_Params lifetime=120
endscript


script name_end_scene
    fadetoblack on time=0.5 alpha=1
    wait 0.6 seconds
    name_off_horse
    name_gone peds=[ m_in_your_name_wife m_in_your_name_rancher ]
    // The real Colton: a double of him doesn't always show up.
    hero:Teleport node=m_in_your_name_colton_end orient
    Forced_create name=m_in_your_name_soldier
    Forced_create name=m_in_your_name_girl_end
    wait 2 gameframes
    m_in_your_name_soldier:aiinfo_setinvincible
    m_in_your_name_soldier:agent_initfactions faction_set=faction_generic_friend
    m_in_your_name_soldier:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_male_streetsit_idle2 weight=1 } ] }
    m_in_your_name_girl_end:aiinfo_setinvincible
    m_in_your_name_girl_end:StandIdle
    name_blood
    wait 0.5 seconds
    fadetoblack off time=0.5
    BlockWithSimpleCutscene start targetid=m_in_your_name_soldier name_shot_wide frames=120 dont_wait_for_stream donthideplayer
    hero:hide
    name_say who=m_in_your_name_soldier name_shot_soldier text=str_m_in_your_name_say_train words=12
    name_say who=m_in_your_name_soldier name_shot_soldier text=str_m_in_your_name_say_17 words=7
    name_say who=m_in_your_name_soldier name_shot_soldier text=str_m_in_your_name_say_18 words=3
    name_say who=m_in_your_name_soldier name_shot_soldier text=str_m_in_your_name_say_19 words=10
    name_say who=m_in_your_name_soldier name_shot_soldier text=str_m_in_your_name_say_20 words=4
    name_say who=m_in_your_name_soldier name_shot_soldier text=str_m_in_your_name_say_21 words=8
    name_say who=m_in_your_name_girl_end name_shot_end text=str_m_in_your_name_say_22 words=3
    // He has no answer.
    hero:unhide
    BlockWithSimpleCutscene targetid=hero name_shot_last frames=110 dont_wait_for_stream donthideplayer
    name_say who=hero name_shot_last text=str_m_in_your_name_say_23 words=11
    name_say end who=hero name_shot_last text=str_m_in_your_name_say_24 words=8
    fadetoblack on time=0.5 alpha=1
    wait 0.6 seconds
    hero:Teleport node=m_in_your_name_after orient
    skatercam0:aimcamera_reset
    fadetoblack off time=0.3 no_wait
endscript


// As afterword_say, but Colton is a double here, so nobody is hidden.
script name_say
    BlockWithSimpleCutscene {
        <...>
        frames=(60 + 24 * <words>)
        targetid=<who>
        StreamAndText=<text>
        always_show_text
        dont_wait_for_stream
        donthideplayer
    }
endscript


// --- People

script name_talk
    <who>:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
endscript


script name_off_horse
    if hero:ride_getmountid
        hero:DismountRequested
        wait 2 seconds
    endif
endscript


// Until Colton is there.
script name_reach
    GetNode <node>
    <there>=(<node>.pos)
    begin
        GetDistance objecta=hero posb=<there>
        if (<dist_atob> < <near>)
            break
        endif
        wait 5 gameframes
    repeat
endscript


// Create everyone in peds who isn't there.
script name_make
    GetArraySize <peds>
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        if not IsAlive name=<ped>
            Forced_create name=<ped>
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    wait 1 gameframe
endscript


script name_calm
    GetArraySize <peds>
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        <ped>:agent_initfactions faction_set=faction_generic_friend
        <ped>:aiinfo_setinvincible
        <ped>:StandIdle
        <index>=(<index> + 1)
    repeat <array_size>
endscript


script name_gone
    GetArraySize <peds>
    <index>=0
    begin
        name_gone_one name=(<peds> [ <index> ])
        <index>=(<index> + 1)
    repeat <array_size>
endscript


script name_gone_one
    if IsAlive name=<name>
        kill name=<name>
    endif
endscript


// A line while the game goes on.
script name_line time=5
    spawnscriptlater HUD_objective_dialog params={ character_name=<name> text=<text> Speaker=<who> wait_time=<time> }
endscript
