// Night Train: from the roof of the last car forward to the strongbox, while the
// train runs from Dodge to Empire. That takes night_train_speed. Too slow, off
// the train or dead: start again.
//
// Nobody but Colton can ride a moving car: the ground takes everyone else. So
// they are locked to a spot on their car. They still turn, aim, shoot and die.
m_night_train_checkpoints = {
    ride = {
        checkpoint
        text = str_m_night_train_ride
        restartnode = m_night_train_start
        zone = "z_dodgeskirts"
        run = night_train_ride
    }
}

// Inches per second. The way is 40000 long.
night_train_speed = 190
// 1 once the strongbox is open: then the train may arrive.
night_train_done = 0

// In a car's own space x is to its left, z is forward. The deck is at y 7, the
// roof of the boxcar at 146. The crates on the flatcars are 52 high, enough to
// shoot over, or 95, enough to hide behind.
night_train_cars = [
    m_night_train_box_box
    m_night_train_flat_4_box
    m_night_train_flat_3_box
    m_night_train_flat_2_box
    m_night_train_flat_1_box
    m_night_train_tender_box
    m_night_train_engine_box
]
night_train_crew_4 = [
    { ped=m_night_train_41 at=(55.0, 7.0, -8.0) }
    { ped=m_night_train_42 at=(-52.0, 7.0, -46.0) }
    { ped=m_night_train_43 at=(-50.0, 7.0, 252.0) }
    { ped=m_night_train_44 at=(70.0, 7.0, 288.0) }
]
night_train_crew_3 = [
    { ped=m_night_train_31 at=(70.0, 7.0, 208.0) }
    { ped=m_night_train_32 at=(-72.0, 7.0, 224.0) }
    { ped=m_night_train_33 at=(-51.0, 7.0, -42.0) }
    { ped=m_night_train_34 at=(62.0, 7.0, -98.0) }
]
night_train_crew_2 = [
    { ped=m_night_train_21 at=(55.0, 7.0, -8.0) }
    { ped=m_night_train_22 at=(-52.0, 7.0, -46.0) }
    { ped=m_night_train_23 at=(-50.0, 7.0, 252.0) }
    { ped=m_night_train_24 at=(70.0, 7.0, 288.0) }
]
night_train_crew_1 = [
    { ped=m_night_train_11 at=(70.0, 7.0, 208.0) }
    { ped=m_night_train_12 at=(-72.0, 7.0, 224.0) }
    { ped=m_night_train_13 at=(-51.0, 7.0, -42.0) }
    { ped=m_night_train_14 at=(62.0, 7.0, -98.0) }
]
night_train_crew_0 = [
    { ped=m_night_train_01 at=(-25.0, 92.0, -60.0) }
    { ped=m_night_train_02 at=(25.0, 92.0, 20.0) }
]

night_train_everyone = [
    m_night_train_41 m_night_train_42 m_night_train_43 m_night_train_44
    m_night_train_31 m_night_train_32 m_night_train_33 m_night_train_34
    m_night_train_21 m_night_train_22 m_night_train_23 m_night_train_24
    m_night_train_11 m_night_train_12 m_night_train_13 m_night_train_14
    m_night_train_01 m_night_train_02
]

// Colton's other face. He has no head bones for a face, so he doesn't talk.
Ped_Seth = {
    human_creation_params
    sex = male
    ped_body = { desc_id=Ped_Seth_Body }
    ped_m_head = { desc_id=Ped_Seth_Head }
    inventory = inventory_pistol
    faction = faction_generic_friend
    triggerscript = NullScript
}

script m_night_train_startup
    fadetoblack on time=0 alpha=1
    animload_Veh_Loco
    animload_Veh_Train_Under
    animload_Veh_Tender
    animload_Veh_Tender_Under
endscript


script m_night_train_DEINIT
    custom_mission_deinit
    killspawnedscript id=night_train_scripts
    hero:heroinfo_gettags { difficulty }
    change gun_difficulty=<difficulty>
    EndMusicTrack
endscript


script night_train_ride
    change gun_difficulty=insane
    // A side mission doesn't get the time of its missionlinks entry by itself.
    Set_Current_Time time=night
    // The game's night, but with more light on people.
    TODManager_SetTempTOD { (tod_manager_default_night)
    ambient_red=105 ambient_green=115 ambient_blue=130
    red_0=205 green_0=205 blue_0=255
    red_1=130 green_1=140 blue_1=190
    } transition_length=0
    killspawnedscript id=night_train_scripts
    change night_train_done=0
    fadetoblack on time=0 alpha=1
    night_train_make
    m_night_train_engine:obj_spawnscriptnow night_train_move
    // Setting off takes the whole train to the start of its way at once.
    wait 1 second
    night_train_crew car=m_night_train_flat_4_box crew=night_train_crew_4
    night_train_crew car=m_night_train_flat_3_box crew=night_train_crew_3
    night_train_crew car=m_night_train_flat_2_box crew=night_train_crew_2
    night_train_crew car=m_night_train_flat_1_box crew=night_train_crew_1
    night_train_crew car=m_night_train_tender_box crew=night_train_crew_0
    night_train_bottle name=m_night_train_whiskey_1 car=m_night_train_flat_3_box at=(0.0, 7.0, 255.0)
    night_train_bottle name=m_night_train_whiskey_2 car=m_night_train_flat_1_box at=(0.0, 7.0, 255.0)
    m_night_train_box_box:obj_getposition
    // The node is for the direction: forward.
    hero:Teleport node=m_night_train_start orient
    hero:Teleport position=(<pos> + (0.0, 160.0, 0.0))
    hero:walk_nofallingdamage
    wait 0.5 seconds
    fadetoblack off time=1
    StartMusicTrack track="music\vag\songs\BOSS_Duchie" loop
    spawnscriptlater night_train_watch id=night_train_scripts
    m_night_train_engine:obj_spawnscriptlater night_train_sounds
    cm_objective text=str_m_night_train_goal
    night_train_wake car=m_night_train_flat_4_box crew=night_train_crew_4 near=560
    night_train_wake car=m_night_train_flat_3_box crew=night_train_crew_3
    night_train_wake car=m_night_train_flat_2_box crew=night_train_crew_2
    night_train_wake car=m_night_train_flat_1_box crew=night_train_crew_1
    night_train_wake car=m_night_train_tender_box crew=night_train_crew_0
    BlockUntilDead deathlist=night_train_everyone
    cm_objective text=str_m_night_train_open
    night_train_reach_box
    change night_train_done=1
    killspawnedscript id=night_train_scripts
    night_train_end
    cm_complete
endscript


script night_train_make
    // Not through the wreck of Magruder's train.
    ChangeNodeFlag nodeflag_z_mine_train 0
    ChangeNodeFlag nodeflag_z_mineskirts_train 0
    Forced_create name=m_night_train_engine
    Forced_create name=m_night_train_tender
    Forced_create name=m_night_train_flat_1
    Forced_create name=m_night_train_flat_2
    Forced_create name=m_night_train_flat_3
    Forced_create name=m_night_train_flat_4
    Forced_create name=m_night_train_box
    wait 1 gameframe
    Train_LinkTrain {
        traincars=[
            m_night_train_engine
            m_night_train_tender
            m_night_train_flat_1
            m_night_train_flat_2
            m_night_train_flat_3
            m_night_train_flat_4
            m_night_train_box
        ]
        smoothing=3.0
    }
    m_night_train_engine_ucb:hide
endscript


script night_train_move
    obj_setpathvelocity night_train_speed ips
    obj_setpathacceleration 50 fpsps
    obj_setpathdeceleration 10 fpsps
    obj_sticktoground distAbove=2 distBelow=2 instantly
    obj_followpath name=m_night_train_way_01
    obj_setpathturndist 5 feet
    Train_RunUp name=m_night_train_engine
    obj_waitmove
    if (night_train_done=0)
        night_train_fail text=str_m_night_train_late
    endif
endscript


script night_train_sounds
    obj_playstream Train_Whistle_Medium_01_14k vol=200 dropoff=1000
    obj_playsound Train_Running_Tracks_Lp_18k vol=90 dropoff=400
    obj_playsound Train_Running_Steam_Lp_28k vol=80 dropoff=800
    begin
        wait randomrange (25.0, 40.0) seconds
        obj_playstream Train_Whistle_Medium_02_14k vol=200 dropoff=1000
    repeat
endscript


script night_train_fail
    spawnscriptlater Failmission params={ FailMessage=<text> }
endscript


// Put a car's crew in their places. They don't see Colton yet.
script night_train_crew
    GetArraySize <crew>
    <index>=0
    begin
        <man>=(<crew> [ <index> ])
        <ped>=(<man>.ped)
        <at>=(<man>.at)
        Forced_create name=<ped>
        wait 1 gameframe
        <ped>:navigation_pauseverticalmovement
        <ped>:navigation_settraversal
        <ped>:obj_locktoobject objectname=<car> <at> norotation
        <ped>:StandIdle
        <index>=(<index> + 1)
    repeat <array_size>
endscript


// Whiskey for the way. Between where two of the crew stand, so it's on Colton's way.
script night_train_bottle
    Forced_create name=<name>
    wait 1 gameframe
    <name>:obj_locktoobject objectname=<car> <at> norotation
endscript


// They see him when he is on the next car, or when one of them is hit.
script night_train_wake near=900
    spawnscriptlater night_train_wait params={ <...> } id=night_train_scripts
endscript


script night_train_wait
    GetArraySize <crew>
    begin
        wait 5 gameframes
        <car>:obj_getposition
        <car_pos>=<pos>
        hero:obj_getposition
        GetDistance posa=<pos> posb=<car_pos>
        if (<dist_atob> < <near>)
            break
        endif
        <index>=0
        <hurt>=0
        begin
            <ped>=((<crew> [ <index> ]).ped)
            // IsAlive is still true for a body.
            if Ai_IsDead name=<ped>
                <hurt>=1
            endif
            <index>=(<index> + 1)
        repeat <array_size>
        if (<hurt>=1)
            break
        endif
    repeat
    <index>=0
    begin
        <ped>=((<crew> [ <index> ]).ped)
        if not Ai_IsDead name=<ped>
            <ped>:AI_GiveOrder name=Behavior_AutoFire params={ object=hero }
        endif
        <index>=(<index> + 1)
    repeat <array_size>
endscript


// Fails the mission once Colton is off the train.
script night_train_watch
    GetArraySize night_train_cars
    <off>=0
    begin
        wait 10 gameframes
        <on>=0
        <index>=0
        hero:obj_getposition
        <me>=<pos>
        begin
            <car>=(night_train_cars [ <index> ])
            <car>:obj_getposition
            GetDistance posa=<me> posb=<pos>
            if (<dist_atob> < 440)
                if ((<me>.(0.0, 1.0, 0.0)) > ((<pos>.(0.0, 1.0, 0.0)) - 20.0))
                    <on>=1
                endif
            endif
            <index>=(<index> + 1)
        repeat <array_size>
        if (<on>=1)
            <off>=0
        else
            <off>=(<off> + 1)
            if (<off>=5)
                night_train_fail text=str_m_night_train_off
                break
            endif
        endif
    repeat
endscript


// The strongbox is the tall crate on the right, at the front of the first flatcar.
script night_train_reach_box
    begin
        m_night_train_tender_box:obj_getposition
        <tender>=<pos>
        m_night_train_flat_1_box:obj_getposition
        GetDistance posa=<pos> posb=<tender>
        <near>=(<dist_atob> - 170.0)
        hero:obj_getposition
        GetDistance posa=<pos> posb=<tender>
        if (<dist_atob> < <near>)
            break
        endif
        wait 5 gameframes
    repeat
endscript


script night_train_end
    fadetoblack on time=0.3 alpha=1
    wait 0.4 seconds
    EndMusicTrack
    night_train_stand ped=m_night_train_last_man car=m_night_train_tender_box at=(0.0, 92.0, -115.0) angles=(0.0, 180.0, 0.0)
    fadetoblack off time=0.3
    // Colton is off screen: behind him the camera ends up inside the cars.
    night_train_say start who=m_night_train_last_man text=str_m_night_train_say_1 frames=156
    night_train_say who=m_night_train_last_man text=str_m_night_train_say_2 frames=396
    night_train_say who=m_night_train_last_man text=str_m_night_train_say_3 frames=132
    night_train_say who=m_night_train_last_man text=str_m_night_train_say_4 frames=348
    night_train_say who=m_night_train_last_man text=str_m_night_train_say_5 frames=444
    fadetoblack on time=0.3 alpha=1 no_wait
    night_train_say end who=m_night_train_last_man text="" frames=30
    night_train_earlier
endscript


// Back to Dodge, before the ride: the train leaves, and Seth stands by the track.
// He has the gold already.
script night_train_earlier
    fadetoblack on time=0 alpha=1
    JumpToZone zone="z_dodgeskirts"
    hero:Teleport node=m_night_train_start orient
    kill prefix="m_night_train_"
    wait 2 gameframes
    night_train_make
    m_night_train_engine:obj_spawnscriptnow night_train_move
    Forced_create name=m_night_train_seth
    wait 1 gameframe
    m_night_train_seth:navigation_settraversal
    m_night_train_seth:StandIdle
    wait 1 second
    m_night_train_box_box:obj_getposition
    hero:Teleport position=(<pos> + (0.0, 160.0, 0.0))
    wait 0.3 seconds
    fadetoblack off time=0.5 no_wait
    night_train_say start text=str_m_night_train_earlier frames=340 lockto=world pos=(45090.0, -1165.0, -9120.0) quat=(0.006561, -0.976865, -0.030288) fov=60.0
    night_train_say end who=m_night_train_seth text="" frames=180
endscript


script night_train_stand
    Forced_create name=<ped>
    wait 1 gameframe
    <ped>:navigation_pauseverticalmovement
    <ped>:navigation_settraversal
    <ped>:obj_locktoobject objectname=<car> <at> angles=<angles>
    <ped>:StandIdle
endscript


// One line of talk, with the camera on who.
script night_train_say frames=100 who=world
    BlockWithSimpleCutscene {
        <...>
        targetid=<who>
        StreamAndText=<text>
        always_show_text
        dont_wait_for_stream
        donthideplayer
    }
endscript
