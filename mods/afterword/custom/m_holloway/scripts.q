// Holloway's Crusade: hold the fort that Colton took with the Blackfeet (m_af)
// against the last of Magruder's men. First riders come over the field, then
// keelboats and canoes on the river, and in the end through the gate. Their captain
// only sends them: he rides away.
//
// The gate has a meter, and only men close to it and the keelboats' guns hurt it.
m_holloway_checkpoints = {
    orders = {
        checkpoint
        text = str_m_holloway_title
        restartnode = m_holloway_at_shore
        zone = "z_steamboat"
        run = holloway_orders
    }
    riders = {
        checkpoint
        text = str_m_holloway_riders
        restartnode = m_holloway_at_tower_1
        zone = "z_fort"
        run = holloway_riders
    }
    boats = {
        checkpoint
        text = str_m_holloway_boats
        restartnode = m_holloway_at_tower_2
        zone = "z_fort"
        run = holloway_boats
    }
    captain = {
        checkpoint
        text = str_m_holloway_captain
        restartnode = m_holloway_at_yard
        zone = "z_fort"
        run = holloway_last
    }
}

holloway_gate_health = 1000.0
// Magruder's militia are tough one at a time. There are a lot of them here.
holloway_man_health = 120
// The last ones he sends into the yard.
holloway_best_health = 300
// Canoes and keelboats that still have to be dealt with.
holloway_boats_left = 0

holloway_riders_all = [
    { ped=m_holloway_rider_1 horse=m_holloway_horse_1 road=m_holloway_road_a_1 }
    { ped=m_holloway_rider_2 horse=m_holloway_horse_2 road=m_holloway_road_b_1 }
    { ped=m_holloway_rider_3 horse=m_holloway_horse_3 road=m_holloway_road_a_1 }
    { ped=m_holloway_rider_4 horse=m_holloway_horse_4 road=m_holloway_road_b_1 }
    { ped=m_holloway_rider_5 horse=m_holloway_horse_5 road=m_holloway_road_a_1 }
    { ped=m_holloway_rider_6 horse=m_holloway_horse_6 road=m_holloway_road_b_1 }
    { ped=m_holloway_rider_7 horse=m_holloway_horse_7 road=m_holloway_road_a_1 }
    { ped=m_holloway_rider_8 horse=m_holloway_horse_8 road=m_holloway_road_b_1 }
]

holloway_guards_all = [
    { ped=m_holloway_guard_1 horse=m_holloway_guard_horse_1 }
    { ped=m_holloway_guard_2 horse=m_holloway_guard_horse_2 }
    { ped=m_holloway_guard_3 horse=m_holloway_guard_horse_3 }
    { ped=m_holloway_guard_4 horse=m_holloway_guard_horse_4 }
    { ped=m_holloway_guard_5 horse=m_holloway_guard_horse_5 }
    { ped=m_holloway_guard_6 horse=m_holloway_guard_horse_6 }
]
holloway_guard_peds = [
    m_holloway_guard_1 m_holloway_guard_2 m_holloway_guard_3 m_holloway_guard_4 m_holloway_guard_5 m_holloway_guard_6
]
// No more than seven at a time: an eighth stops on the road for good.
holloway_wave_2 = [
    m_holloway_foot_1 m_holloway_foot_2 m_holloway_foot_3 m_holloway_foot_4
    m_holloway_foot_5 m_holloway_foot_6 m_holloway_foot_7
]
holloway_wave_3 = [
    m_holloway_foot_9 m_holloway_foot_10 m_holloway_foot_11 m_holloway_foot_12
    m_holloway_foot_7 m_holloway_foot_8
]
holloway_last_peds = [
    m_holloway_rider_1 m_holloway_rider_2 m_holloway_rider_3 m_holloway_rider_4 m_holloway_rider_5 m_holloway_rider_6
    m_holloway_foot_9 m_holloway_foot_10 m_holloway_foot_11 m_holloway_foot_12
    m_holloway_foot_7 m_holloway_foot_8
]
holloway_charge_4 = [
    m_holloway_rider_1 m_holloway_rider_2 m_holloway_rider_3 m_holloway_rider_4
]
holloway_charge_6 = [
    m_holloway_rider_1 m_holloway_rider_2 m_holloway_rider_3 m_holloway_rider_4
    m_holloway_rider_5 m_holloway_rider_6
]
holloway_charge_8 = [
    m_holloway_rider_1 m_holloway_rider_2 m_holloway_rider_3 m_holloway_rider_4
    m_holloway_rider_5 m_holloway_rider_6 m_holloway_rider_7 m_holloway_rider_8
]

// They come back until each has made its trips.
holloway_canoes = [
    {
        boat = m_holloway_canoe_1
        crew = [ m_holloway_boatman_11 m_holloway_boatman_12 m_holloway_boatman_13 ]
        way = m_holloway_canoe_way_1_1
        land = m_holloway_canoe_land_1
        shore = (49800.0, -983.27, -30160.0)
        delay = 1
    }
    {
        boat = m_holloway_canoe_2
        crew = [ m_holloway_boatman_21 m_holloway_boatman_22 m_holloway_boatman_23 ]
        way = m_holloway_canoe_way_2_1
        land = m_holloway_canoe_land_2
        shore = (50090.0, -1043.76, -30080.0)
        delay = 5
    }
    {
        boat = m_holloway_canoe_3
        crew = [ m_holloway_boatman_31 m_holloway_boatman_32 m_holloway_boatman_33 ]
        way = m_holloway_canoe_way_3_1
        land = m_holloway_canoe_land_3
        shore = (50380.0, -1094.9, -29960.0)
        delay = 9
    }
    {
        boat = m_holloway_canoe_4
        crew = [ m_holloway_boatman_41 m_holloway_boatman_42 m_holloway_boatman_43 ]
        way = m_holloway_canoe_way_4_1
        land = m_holloway_canoe_land_4
        shore = (49090.0, -997.69, -28560.0)
        delay = 13
    }
    {
        boat = m_holloway_canoe_5
        crew = [ m_holloway_boatman_51 m_holloway_boatman_52 m_holloway_boatman_53 ]
        way = m_holloway_canoe_way_5_1
        land = m_holloway_canoe_land_5
        shore = (49080.0, -1115.79, -28240.0)
        delay = 17
    }
]
holloway_keels = [
    {
        boat = m_holloway_keel_1
        gun = m_holloway_keel_gun_1
        node = m_holloway_keel_node_1
        man = m_holloway_gunner_1
        way = m_holloway_keel_way_1_1
        stop = (49900.0, -1210.0, -31460.0)
        delay = 3
    }
    {
        boat = m_holloway_keel_2
        gun = m_holloway_keel_gun_2
        node = m_holloway_keel_node_2
        man = m_holloway_gunner_2
        way = m_holloway_keel_way_2_1
        stop = (50800.0, -1210.0, -32000.0)
        delay = 25
    }
    {
        boat = m_holloway_keel_3
        gun = m_holloway_keel_gun_3
        node = m_holloway_keel_node_3
        man = m_holloway_gunner_3
        way = m_holloway_keel_way_3_1
        stop = (51800.0, -1210.0, -32300.0)
        delay = 45
    }
]

// Everyone but the captain in the scene of his orders.
holloway_cut_riders = [
    { ped=m_holloway_cut_rider_1 horse=m_holloway_cut_horse_1 }
    { ped=m_holloway_cut_rider_2 horse=m_holloway_cut_horse_2 }
    { ped=m_holloway_cut_rider_3 horse=m_holloway_cut_horse_3 }
    { ped=m_holloway_cut_rider_4 horse=m_holloway_cut_horse_4 }
]
holloway_cut_rowers = [ m_holloway_cut_rower_1 m_holloway_cut_rower_2 m_holloway_cut_rower_3 ]
holloway_cut_men = [
    m_holloway_cut_man_1 m_holloway_cut_man_2 m_holloway_cut_man_3
    m_holloway_cut_rower_1 m_holloway_cut_rower_2 m_holloway_cut_rower_3
]
holloway_cut_boats = [ m_holloway_cut_canoe_1 m_holloway_cut_canoe_2 m_holloway_cut_canoe_3 m_holloway_cut_keel ]

// In a canoe, whose bow is at z 100 or so.
holloway_seats = [ (0.0, -15.0, 70.0) (0.0, -15.0, 0.0) (0.0, -15.0, -70.0) ]

holloway_shot_wide0 = { lockto=world pos=(19873.5, -788.0, -44115.0) quat=(-0.060962, -0.812252, 0.086317) fov=55.0 }
holloway_shot_wide1 = { lockto=world pos=(20248.2, -908.0, -44164.5) quat=(-0.046195, -0.828271, 0.069049) fov=55.0 }
holloway_shot_captain = { lockto=world pos=(21011.9, -1024.0, -44341.3) quat=(-0.008224, 0.601365, -0.006190) fov=50.0 }
holloway_shot_over = { lockto=world pos=(20891.7, -988.0, -44192.8) quat=(-0.014187, -0.981686, 0.081055) fov=50.0 }
holloway_shot_man = { lockto=world pos=(20888.2, -998.0, -44351.9) quat=(0.001741, -0.991336, -0.013208) fov=45.0 }
holloway_shot_back = { lockto=world pos=(20942.6, -1020.0, -44366.7) quat=(-0.016883, 0.205742, -0.003550) fov=50.0 }
holloway_shot_riders = { lockto=world pos=(20796.3, -1053.0, -44295.3) quat=(0.047824, -0.860462, -0.082209) fov=55.0 }
holloway_shot_boats = { lockto=world pos=(20888.2, -1008.0, -44316.5) quat=(-0.048725, 0.912474, -0.114032) fov=68.0 }
holloway_shot_foot = { lockto=world pos=(20607.5, -1013.0, -44643.9) quat=(-0.033495, -0.405367, 0.014865) fov=50.0 }
holloway_shot_close = { lockto=world pos=(20804.7, -1023.0, -44459.4) quat=(0.006577, -0.507112, -0.003870) fov=50.0 }
holloway_shot_away = { lockto=world pos=(20790.0, -985.0, -44215.0) quat=(-0.025179, -0.749582, 0.028561) fov=55.0 }
holloway_shot_row = { lockto=world pos=(20440.0, -1015.0, -44610.0) quat=(-0.070515, 0.835395, -0.110350) fov=55.0 }

holloway_ride = {
    speed = 32
    point_arrival_distance = 150.0
    arrival_distance = 150.0
    tighter_animal_rotations
    rot_smoothing_factor = 0.0
}
// Slower than the attack, so that he can be seen riding off.
holloway_ride_away = {
    speed = 24
    point_arrival_distance = 150.0
    arrival_distance = 150.0
    tighter_animal_rotations
}
holloway_run = {
    movement = run_fast
    stop_distance = 60
    arrival_distance = 60
    point_arrival_distance = 60
}

script m_holloway_startup
    animload_M_AF
    animload_M_AF_Indian
endscript


script m_holloway_DEINIT
    custom_mission_deinit
    killspawnedscript id=holloway_scripts
    change disable_pedlife=0
    hide_mission_meter
    SetCOIMMaxDist max_dist=(Generic_COIM_Params.coim_max_distance)
    // Free roam has them open.
    Open_z_fort_Main_front_gates
    hero:heroinfo_gettags { difficulty }
    change gun_difficulty=<difficulty>
    EndMusicTrack
endscript


// Holloway sends his men out from the river bank by the wrecked steamboat, far from the fort.
// Played with the mission's own people. Returns, also when skipped, and the riders come next.
script holloway_orders
    fadetoblack on time=0 alpha=1
    holloway_cover
    change disable_pedlife=1
    Set_Current_Time time=afternoon
    Forced_create name=m_holloway_captain
    Forced_create name=m_holloway_captain_horse
    <index>=0
    begin
        Forced_create name=(holloway_cut_boats [ <index> ])
        <index>=(<index> + 1)
    repeat 4
    wait 2 gameframes
    m_holloway_captain:Teleport node=m_holloway_cut_spot_1 orient
    m_holloway_captain_horse:Teleport node=m_holloway_cut_spot_3 orient
    holloway_calm ped=m_holloway_captain
    <index>=0
    begin
        <man>=(holloway_cut_men [ <index> ])
        Forced_create name=<man>
        wait 1 gameframe
        holloway_calm ped=<man>
        <man>:StandIdle
        <index>=(<index> + 1)
    repeat 6
    <index>=0
    begin
        <man>=(holloway_cut_riders [ <index> ])
        holloway_mount ped=(<man>.ped) horse=(<man>.horse)
        holloway_calm ped=(<man>.ped)
        <index>=(<index> + 1)
    repeat 4
    holloway_speak
    wait 0.5 seconds
    StartMusicTrack track="music\vag\songs\LastBattle" loop
    fadetoblack on time=0 alpha=1
    DestroyScreenElement id=holloway_cover_black
    fadetoblack off time=1 no_wait
    holloway_shot start frames=300 Controlscript=holloway_dolly params={ from=holloway_shot_wide0 to=holloway_shot_wide1 time=5.5 }
    holloway_talk text=str_m_holloway_order_1 words=10 holloway_shot_captain
    holloway_talk text=str_m_holloway_order_2 words=12 holloway_shot_captain
    holloway_talk text=str_m_holloway_order_3 words=10 holloway_shot_over
    holloway_shot frames=24 holloway_shot_over
    holloway_talk text=str_m_holloway_order_4 words=5 holloway_shot_man
    holloway_shot frames=24 holloway_shot_man
    holloway_talk text=str_m_holloway_order_5 words=11 holloway_shot_back
    holloway_talk text=str_m_holloway_order_6 words=10 holloway_shot_riders
    m_holloway_captain:Teleport node=m_holloway_cut_spot_2 orient
    holloway_shot frames=24 holloway_shot_boats
    holloway_talk text=str_m_holloway_order_7 words=13 holloway_shot_boats
    holloway_talk text=str_m_holloway_order_8 words=9 holloway_shot_foot
    holloway_talk text=str_m_holloway_order_9 words=7 holloway_shot_close
    m_holloway_captain:Teleport node=m_holloway_cut_spot_1 orient
    holloway_talk text=str_m_holloway_order_10 words=10 holloway_shot_captain
    spawnscriptlater holloway_ride_out id=holloway_scripts
    spawnscriptlater holloway_row_out id=holloway_scripts
    holloway_shot frames=240 holloway_shot_away
    holloway_shot frames=150 holloway_shot_row
    fadetoblack on time=0.8 alpha=1
    holloway_shot end frames=60 holloway_shot_row
    fadetoblack on time=0 alpha=1
    killspawnedscript id=holloway_scripts
    kill name=m_holloway_captain
    kill name=m_holloway_captain_horse
    kill prefix="m_holloway_cut_rider"
    kill prefix="m_holloway_cut_horse"
    kill prefix="m_holloway_cut_man"
    kill prefix="m_holloway_cut_rower"
    kill prefix="m_holloway_cut_canoe"
    kill name=m_holloway_cut_keel
    // To the fort, for the rest of the mission.
    JumpToZone zone="z_fort"
    hero:Teleport node=m_holloway_at_tower_1 orient
endscript


// One after the other, the nearest to the way out first, or they ride into each other.
script holloway_ride_out
    <index>=3
    begin
        <man>=(holloway_cut_riders [ <index> ])
        <ped>=(<man>.ped)
        if IsAlive name=<ped>
            <ped>:AI_GiveOrder name=Behavior_FollowPath params={ waypoint=m_holloway_cut_road_1 movement_desc=holloway_ride_away }
        endif
        <index>=(<index> - 1)
        wait 0.35 seconds
    repeat 4
endscript


// The rowers get in while the riders are in view, so that the canoe already moves when it
// is seen: they always paddle.
script holloway_row_out
    wait 2.5 seconds
    <index>=0
    begin
        if IsAlive name=(holloway_cut_rowers [ <index> ])
            holloway_seat ped=(holloway_cut_rowers [ <index> ]) boat=m_holloway_cut_canoe_1 seat=(holloway_seats [ <index> ])
        endif
        <index>=(<index> + 1)
    repeat 3
    if IsCreated m_holloway_cut_canoe_1
        m_holloway_cut_canoe_1:obj_spawnscriptlater holloway_row params={ way=m_holloway_cut_river_1 speed=10 }
    endif
endscript


// Nobody looks for a fight during the scene.
script holloway_calm
    <ped>:agent_initfactions faction_set=faction_BlockUntilGoalPed
    <ped>:aiinfo_setinvincible
endscript


// How the captain stands while he talks. The game's usual gestures for that put his
// left hand through his sabre.
holloway_captain_anims = [ { anim=Ped_Enemy_StandIdle01 weight=1 } { anim=Ped_Male_TalkIdle3 weight=1 } ]

script holloway_speak
    m_holloway_captain:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=holloway_captain_anims }
endscript


// The game fades in by itself when a stage starts, before there is anything to see. This
// stays black behind that.
script holloway_cover
    if ScreenElementExists id=holloway_cover_black
        DestroyScreenElement id=holloway_cover_black
    endif
    SetScreenElementLock id=root_window off
    CreateScreenElement {
        id=holloway_cover_black
        parent=root_window
        type=SpriteElement
        texture=black
        pos=(320.0, 240.0)
        scale=(300.0, 200.0)
        rgba=[ 0 0 0 128 ]
        z_priority=9999
    }
endscript


script holloway_dolly
    cinematiccamera_domorph <from> time=0 block
    cinematiccamera_domorph <to> time=<time> block motion=linear
endscript


// The place and the hour, for all stages.
script holloway_scenery
    fadetoblack on time=0 alpha=1
    killspawnedscript id=holloway_scripts
    change gun_difficulty=insane
    // Nobody strolls about in a siege.
    change disable_pedlife=1
    // A side mission doesn't get the time of its missionlinks entry by itself.
    Set_Current_Time time=afternoon
    // The field and the river are far below the towers.
    SetCOIMMaxDist max_dist=10000
    close_z_fort_Main_front_gates
    Open_Z_Fort_Doors_4_cannon02_restart
    Open_Z_Fort_Door_tower01_top_backZ_Fort_Door_tower02_top_front
endscript


script holloway_setup
    holloway_scenery
    holloway_friend name=m_holloway_fad
    holloway_friend name=m_holloway_brave_1
    holloway_friend name=m_holloway_brave_2
    holloway_friend name=m_holloway_brave_3
endscript


// They shoot, but it's up to Colton: their guns do no harm.
script holloway_friend
    if not IsAlive name=<name>
        Forced_create name=<name>
        wait 1 gameframe
    endif
    <name>:aiinfo_setinvincible
    <name>:aiinfo_disablecanstun
    <name>:inventory_init inventory={ inventory_rifle_noDamage }
    // Kept to an area with nothing in it: they would take the cannon otherwise,
    // and Colton can't use one that is taken.
    <name>:navigation_settraversal
    <name>:AI_GiveOrder name=Style_Balanced params={ combat_areas=[ holloway_nowhere ] }
endscript


script holloway_say time=3
    HUD_objective_dialog {
    character_name=str_m_holloway_fad
    StreamAndText=<line>
    vol=200
    dropoff_dist=2000
    Speaker=m_holloway_fad
    time=<time>
    }
endscript


// The gate holds as long as the meter isn't empty.
script holloway_guard_gate
    Create_mission_meter_placeholder health=holloway_gate_health name=str_m_holloway_gate
    show_mission_meter
    spawnscriptlater holloway_watch_gate id=holloway_scripts
endscript


script holloway_watch_gate
    begin
        wait 10 gameframes
        mission_meter_gethealth
        if (<health> < 1)
            spawnscriptlater Failmission params={ FailMessage=str_m_holloway_fallen }
            break
        endif
    repeat
endscript


// Spawned for every attacker: once he is at the gate, he breaks it down.
script holloway_storm riding=0
    begin
        wait 1 second
        if not IsCreated <ped>
            break
        endif
        if Ai_IsDead name=<ped>
            break
        endif
        <ped>:obj_getposition
        GetDistance posa=<pos> posb=(47060.0, -540.0, -28900.0)
        if (<dist_atob> < 750)
            mission_meter_damage damage=2.0
        endif
        // One who has lost his horse goes the rest of the way on foot.
        if (<riding>=1)
            if not <ped>:agent_hasvehicle
                <riding>=0
                holloway_run_in ped=<ped>
            endif
        endif
    repeat
endscript


// To the loop in front of the gate, on foot.
script holloway_run_in
    <ped>:AI_GiveOrder {
    name=Style_FollowPathCombat
    params={
    waypoint=m_holloway_siege_1
    movement_desc=holloway_run
    threats=[ { name=hero init_danger=99999 min_danger=99999 } ]
    } }
endscript


script holloway_riders
    holloway_setup
    holloway_guard_gate
    wait 0.5 seconds
    fadetoblack off time=1
    StartMusicTrack track="music\vag\songs\B2CannonAttac" loop
    cm_objective text=str_m_holloway_goal_riders time=6
    holloway_charge group=holloway_charge_4
    holloway_say line=AF_fad_cannon02_objective_update01
    cm_objective text=str_m_holloway_goal_more
    holloway_charge group=holloway_charge_6
    cm_objective text=str_m_holloway_goal_more
    holloway_charge group=holloway_charge_8
    killspawnedscript id=holloway_scripts
    wait 2 seconds
endscript


// The riders in group, the first ones of holloway_riders_all, come over the field.
// Ends when they are dead.
script holloway_charge
    GetArraySize <group>
    <index>=0
    begin
        <man>=(holloway_riders_all [ <index> ])
        <ped>=(<man>.ped)
        <horse>=(<man>.horse)
        kill name=<ped>
        kill name=<horse>
        wait 1 gameframe
        holloway_mount ped=<ped> horse=<horse>
        wait 1 gameframe
        // A shot may have got him already. Orders to someone who is gone crash
        // the game.
        if IsAlive name=<ped>
            <ped>:aiinfo_sethealth holloway_man_health
            holloway_ride_in ped=<ped> road=(<man>.road)
            spawnscriptlater holloway_storm params={ ped=<ped> riding=1 } id=holloway_scripts
        endif
        <index>=(<index> + 1)
        wait 0.2 seconds
    repeat <array_size>
    holloway_mark group=<group>
    BlockUntilDead deathlist=<group>
    // Until holloway_storm has seen it too: the next riders have the same names.
    wait 1.5 seconds
endscript


// The game's own Forced_CreateOnHorse makes the horse next to Colton, and can't
// bring it this far.
script holloway_mount
    Forced_create name=<horse>
    Forced_create name=<ped>
    wait 1 gameframe
    holloway_saddle ped=<ped> horse=<horse>
endscript


script holloway_saddle
    if IsAlive name=<ped>
        if IsAlive name=<horse>
            <ped>:Interest_SetVehicle vehicle=<horse>
            <ped>:AI_GiveOrder name=Behavior_PlaceOnVehicle params={ attach_type=driver }
        endif
    endif
    wait 5 gameframes
endscript


script holloway_ride_in
    <ped>:AI_GiveOrder {
    name=Style_VehiclePathCombat
    params={
    waypoint=<road>
    movement_desc=holloway_ride
    on_foot_behavior_id=Style_Aggressive
    threats=[ { name=hero init_danger=99999 min_danger=99999 } ]
    } }
endscript


script holloway_mark
    killspawnedscript id=custom_mission_arrows
    spawnscriptlater SetMapArrowGroup params={ group=<group> } id=custom_mission_arrows
endscript


script holloway_boats
    holloway_setup
    holloway_guard_gate
    wait 0.5 seconds
    fadetoblack off time=1
    StartMusicTrack track="music\vag\songs\R2CannonCavalry" loop
    cm_objective text=str_m_holloway_goal_boats time=6
    GetArraySize holloway_keels
    <keels>=<array_size>
    GetArraySize holloway_canoes
    <canoes>=<array_size>
    change holloway_boats_left=(<keels> + <canoes>)
    <index>=0
    begin
        <it>=(holloway_keels [ <index> ])
        spawnscriptlater holloway_keel params={ (<it>) } id=holloway_scripts
        <index>=(<index> + 1)
    repeat <keels>
    <index>=0
    begin
        <it>=(holloway_canoes [ <index> ])
        spawnscriptlater holloway_canoe params={ (<it>) } id=holloway_scripts
        <index>=(<index> + 1)
    repeat <canoes>
    wait 4 seconds
    holloway_say line=AF_fad_cannon02_01
    begin
        wait 10 gameframes
        if (holloway_boats_left < 1)
            break
        endif
    repeat
    killspawnedscript id=holloway_scripts
    holloway_say line=AF_fad_cannon02_objective_update01
    wait 3 seconds
endscript


// A boat follows its way on the water.
script holloway_row turn=20
    obj_setpathvelocity <speed> fps
    obj_setpathacceleration 5 fpsps
    obj_setpathdeceleration 5 fpsps
    obj_followpath name=<way>
    obj_setpathturndist <turn> feet
endscript


script holloway_canoe trips=3
    wait <delay> seconds
    begin
        holloway_canoe_trip <...>
        wait 3 seconds
    repeat <trips>
    change holloway_boats_left=(holloway_boats_left - 1)
endscript


// Out here they don't stay in a seat of the canoe, so they are locked to one.
script holloway_seat
    <ped>:navigation_pauseverticalmovement
    <ped>:navigation_settraversal
    <ped>:obj_locktoobject objectname=<boat> <seat> angles=(0.0, 0.0, 0.0)
    <ped>:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=m_af_indian_canoe_paddle weight=1 } ] }
    <ped>:inventory_giveitem { item_id=oar }
    <ped>:inventory_selectiteminslot { item_slot_id=torch }
    <ped>:inventory_equipitem { equip_slot_id=left_hand }
endscript


// One trip: three men row in, get ashore and run for the gate. It ends when they
// are all dead, on the water or on land.
script holloway_canoe_trip
    GetArraySize <crew>
    kill name=<boat>
    <index>=0
    begin
        kill name=(<crew> [ <index> ])
        <index>=(<index> + 1)
    repeat <array_size>
    wait 1 gameframe
    Forced_create name=<boat>
    CreateCanoeWake objid=<boat>
    <boat>:getsingletag wakeID
    wait 1 gameframe
    <index>=0
    begin
        <ped>=(<crew> [ <index> ])
        Forced_create name=<ped>
        wait 1 gameframe
        if IsAlive name=<ped>
            if IsCreated <boat>
                holloway_seat ped=<ped> boat=<boat> seat=(holloway_seats [ <index> ])
                <ped>:aiinfo_sethealth holloway_man_health
            endif
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    if IsCreated <boat>
        <boat>:obj_spawnscriptlater holloway_row params={ way=<way> speed=16 }
    endif
    <ashore>=0
    begin
        wait 10 gameframes
        holloway_count_alive group=<crew>
        if (<alive_count>=0)
            break
        endif
        if not IsCreated <boat>
            break
        endif
        if Ai_IsDead name=<boat>
            break
        endif
        <boat>:obj_getposition
        GetDistance posa=<pos> posb=<shore>
        if (<dist_atob> < 370)
            <ashore>=1
            break
        endif
    repeat
    <index>=0
    begin
        <ped>=(<crew> [ <index> ])
        if IsCreated <ped>
            if not Ai_IsDead name=<ped>
                <ped>:inventory_removeiteminslot { item_slot_id=torch }
                <ped>:obj_locktoobject off
                <ped>:navigation_resumeverticalmovement
                wait 1 gameframe
                if (<ashore>=1)
                    if IsAlive name=<ped>
                        <ped>:Teleport node=<land>
                        holloway_run_in ped=<ped>
                        spawnscriptlater holloway_storm params={ ped=<ped> } id=holloway_scripts
                        wait 0.7 seconds
                    endif
                else
                    // The canoe went down with him in it.
                    if IsAlive name=<ped>
                        <ped>:die
                    endif
                endif
            endif
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    if (<ashore>=1)
        BlockUntilDead deathlist=<crew>
    endif
    // Not DestroyCanoeWake: it asks the canoe for its wake, and crashes if that has sunk.
    if GotParam wakeID
        if IsCreated <wakeID>
            <wakeID>:emitrate rate=0
            <wakeID>:destroy ifempty=1
        endif
    endif
endscript


script holloway_count_alive
    <alive_count>=0
    GetArraySize <group>
    <index>=0
    begin
        <ped>=(<group> [ <index> ])
        if IsCreated <ped>
            if not Ai_IsDead name=<ped>
                <alive_count>=(<alive_count> + 1)
            endif
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    return alive_count=<alive_count>
endscript


// A keelboat with a gun that shoots at the gate.
script holloway_keel
    wait <delay> seconds
    Forced_create name=<boat>
    CreateKeelBoatWake objid=<boat>
    Forced_create name=<gun>
    Forced_create name=<man>
    Forced_create name=<node>
    wait 1 gameframe
    <gun>:navigation_pauseverticalmovement
    <gun>:obj_locktoobject objectname=<boat> (0.0, 50.0, 300.0)
    <man>:navigation_pauseverticalmovement
    <man>:navigation_settraversal
    <man>:obj_locktoobject objectname=<boat> (0.0, 70.0, 235.0) angles=(0.0, 0.0, 0.0)
    <man>:vision_setgainvisiondist distance=2000000
    <man>:vision_setlosevisiondist distance=2000001
    <man>:vision_setshape shape=sphere
    <man>:vision_disablelos
    <man>:inventory_disabledisarm
    <man>:inventory_init inventory=inventory_rifle_nodrop_nomelee
    <man>:StandIdle
    <boat>:obj_spawnscriptlater holloway_row params={ way=<way> speed=13 turn=40 }
    <there>=0
    // Not BlockUntilDead: a list with a variable in it hangs the game.
    begin
        wait 10 gameframes
        if not IsCreated <boat>
            break
        endif
        if Ai_IsDead name=<boat>
            break
        endif
        if (<there>=0)
            <boat>:obj_getposition
            GetDistance posa=<pos> posb=<stop>
            if (<dist_atob> < 60)
                <there>=1
                wait 1 seconds
                if IsAlive name=<man>
                    // The node he shoots from doesn't move, so he can only man the gun here.
                    <man>:obj_locktoobject off
                    <man>:AI_GiveOrder name=Style_AggressiveCombatNode_Locked params={ area_node_id=<node> threats=[ { name=m_holloway_target_2 init_danger=20000 min_danger=20000 } ] }
                    spawnscriptlater holloway_keel_fire params={ boat=<boat> man=<man> } id=holloway_scripts
                endif
            endif
        endif
    repeat
    kill name=<gun>
    kill name=<node>
    kill name=<man>
    change holloway_boats_left=(holloway_boats_left - 1)
endscript


script holloway_keel_fire
    begin
        BlockUntilEvent type=broadcast_shotfired details={ attacker=<man> }
        if not IsCreated <boat>
            break
        endif
        if not IsAlive name=<man>
            break
        endif
        wait 2 seconds
        mission_meter_damage damage=10.0
    repeat
endscript


// Holloway says his piece, sends his men in and rides away. The gate is blown in, and three
// waves of them come through it.
script holloway_last
    holloway_setup
    holloway_to_yard
    m_holloway_fad:Teleport node=m_holloway_fad_yard orient
    m_holloway_brave_1:Teleport node=m_holloway_brave_yard_1 orient
    m_holloway_brave_2:Teleport node=m_holloway_brave_yard_2 orient
    m_holloway_brave_3:Teleport node=m_holloway_brave_yard_3 orient
    holloway_parley
    CreateExplosion pos=(46880.0, -480.0, -28900.0)
    Open_z_fort_Main_front_gates
    ShakeCamera duration=1 vert_amp=5 horiz_amp=5 vert_vel=5 horiz_vel=5
    cm_objective text=str_m_holloway_goal_captain
    holloway_guards health=holloway_man_health
    holloway_mark group=holloway_guard_peds
    // The next ones have a long way to come, so they leave before the last of these is dead.
    holloway_until_left group=holloway_guard_peds left=2
    cm_objective text=str_m_holloway_goal_foot
    holloway_on_foot group=holloway_wave_2 health=holloway_man_health
    holloway_mark group=holloway_wave_2
    // Dead to the last man: two of them come again.
    BlockUntilDead deathlist=holloway_wave_2
    BlockUntilDead deathlist=holloway_guard_peds
    // The last and the toughest: riders again, and shotguns behind them.
    cm_objective text=str_m_holloway_goal_best
    holloway_far_riders health=holloway_best_health
    holloway_on_foot group=holloway_wave_3 health=holloway_best_health
    holloway_mark group=holloway_last_peds
    BlockUntilDead deathlist=holloway_last_peds
    killspawnedscript id=custom_mission_arrows
    wait 1.5 seconds
    EndMusicTrack
    // Made anew, or he stays crouched as in the fight, and back where there is room for the camera.
    fadetoblack on time=0.3 alpha=1
    wait 0.4 seconds
    kill name=m_holloway_fad
    wait 2 gameframes
    Forced_create name=m_holloway_fad
    wait 1 gameframe
    holloway_calm ped=m_holloway_fad
    m_holloway_fad:Teleport node=m_holloway_fad_yard orient
    wait 0.5 seconds
    fadetoblack off time=0.3 no_wait
    holloway_talk start donthideplayer who=m_holloway_fad text=str_m_holloway_end_1 words=8
    holloway_shot who=m_holloway_fad frames=24
    holloway_talk who=hero text=str_m_holloway_end_2 words=8
    holloway_talk end who=hero text=str_m_holloway_end_3 words=7
    cm_complete
endscript


// The river ends with Colton wherever he is, mostly on a cannon. There he can't be moved, and
// the cannon's camera keeps him out of sight in the scene that follows.
script holloway_to_yard
    hide_mission_meter
    LaunchEvent type=ForceRelease target=hero
    wait 0.5 seconds
    hero:Teleport node=m_holloway_at_yard orient
    hero:unhide
    wait 2 gameframes
endscript


// The talk at the gate, which is still closed. He is gone when this returns, also when it
// is skipped: nobody fights him here.
script holloway_parley
    Forced_create name=m_holloway_captain_horse
    Forced_create name=m_holloway_captain
    wait 1 gameframe
    holloway_calm ped=m_holloway_captain
    // His men wait behind him. holloway_guards makes them anew for the fight.
    holloway_guards calm
    wait 0.5 seconds
    fadetoblack off time=1
    StartMusicTrack track="music\vag\songs\LastBattle" loop
    holloway_talk start donthideplayer who=m_holloway_captain talk_anims=holloway_captain_anims idle_anims=holloway_captain_anims text=str_m_holloway_say_1 words=11
    holloway_talk who=m_holloway_captain talk_anims=holloway_captain_anims idle_anims=holloway_captain_anims text=str_m_holloway_say_2 words=11
    holloway_shot who=m_holloway_captain talk_anims=holloway_captain_anims idle_anims=holloway_captain_anims frames=24
    holloway_talk who=hero text=str_m_holloway_say_3 words=6
    holloway_shot who=hero frames=24
    holloway_talk who=m_holloway_captain talk_anims=holloway_captain_anims idle_anims=holloway_captain_anims text=str_m_holloway_say_4 words=8
    holloway_talk who=m_holloway_captain talk_anims=holloway_captain_anims idle_anims=holloway_captain_anims text=str_m_holloway_say_5 words=7
    holloway_talk end who=m_holloway_captain talk_anims=holloway_captain_anims idle_anims=holloway_captain_anims text=str_m_holloway_say_6 words=8
    // He can't mount in the middle of a scene: that crashes the game.
    fadetoblack on time=0 alpha=1
    m_holloway_captain_horse:Teleport node=m_holloway_away_start orient
    holloway_saddle ped=m_holloway_captain horse=m_holloway_captain_horse
    if IsAlive name=m_holloway_captain
        m_holloway_captain:AI_GiveOrder name=Behavior_FollowPath params={ waypoint=m_holloway_away_1 movement_desc=holloway_ride_away }
    endif
    fadetoblack off time=0.3 no_wait
    holloway_shot start end donthideplayer frames=200 lockto=world pos=(48150.0, -440.0, -28880.0) quat=(-0.109055, -0.851935, 0.196421) fov=50.0
    kill name=m_holloway_captain
    kill name=m_holloway_captain_horse
endscript


// Six riders, from close by. calm: they only wait behind their captain.
script holloway_guards health=120
    <index>=0
    begin
        <man>=(holloway_guards_all [ <index> ])
        <ped>=(<man>.ped)
        <horse>=(<man>.horse)
        kill name=<ped>
        kill name=<horse>
        wait 1 gameframe
        holloway_mount ped=<ped> horse=<horse>
        wait 1 gameframe
        if IsAlive name=<ped>
            if GotParam calm
                holloway_calm ped=<ped>
            else
                <ped>:aiinfo_sethealth <health>
                holloway_ride_in ped=<ped> road=m_holloway_road_in_1
            endif
        endif
        <index>=(<index> + 1)
    repeat 6
endscript


// Six riders from the valley beyond the field, in through the gate.
script holloway_far_riders
    <index>=0
    begin
        <man>=(holloway_riders_all [ <index> ])
        <ped>=(<man>.ped)
        <horse>=(<man>.horse)
        kill name=<ped>
        kill name=<horse>
        wait 1 gameframe
        holloway_mount ped=<ped> horse=<horse>
        wait 1 gameframe
        if IsAlive name=<ped>
            <ped>:aiinfo_sethealth <health>
            holloway_ride_in ped=<ped> road=m_holloway_road_far_1
        endif
        <index>=(<index> + 1)
    repeat 6
endscript


script holloway_until_left
    begin
        holloway_count_alive group=<group>
        if (<alive_count> < (<left> + 1))
            break
        endif
        wait 10 gameframes
    repeat
endscript


// Men who run in through the gate. They start in a hollow of the field that nobody can see
// into from the fort, or in the valley behind it if Colton is out there himself.
script holloway_on_foot
    <from>=m_holloway_road_far_6
    <far>=0
    GetDistance objecta=hero posb=(50190.0, -1000.0, -27804.0)
    if (<dist_atob> < 2600)
        <far>=1
        <from>=m_holloway_road_far_1
    endif
    GetArraySize <group>
    <index>=0
    begin
        <ped>=(<group> [ <index> ])
        kill name=<ped>
        wait 1 gameframe
        Forced_create name=<ped>
        wait 1 gameframe
        if IsAlive name=<ped>
            if (<far>=1)
                <man>=(holloway_riders_all [ <index> ])
                <ped>:Teleport node=(<man>.ped)
            endif
            <ped>:aiinfo_sethealth <health>
            <ped>:AI_GiveOrder {
            name=Style_FollowPathCombat
            params={
            waypoint=<from>
            movement_desc=holloway_run
            threats=[ { name=hero init_danger=99999 min_danger=99999 } ]
            } }
            spawnscriptlater holloway_no_stops id=holloway_scripts params={ ped=<ped> }
        endif
        <index>=(<index> + 1)
        wait 0.2 seconds
    repeat <array_size>
endscript


// Sends a man who stops on the road on again. If that doesn't help he is gone, or the mission
// would never end.
script holloway_no_stops
    <stops>=0
    begin
        if not IsAlive name=<ped>
            break
        endif
        <ped>:obj_getposition
        <was>=<pos>
        wait 3 seconds
        if not IsAlive name=<ped>
            break
        endif
        GetDistance objecta=<ped> posb=(46600.0, -510.0, -28900.0)
        if (<dist_atob> < 1500)
            break
        endif
        GetDistance objecta=<ped> posb=<was>
        if (<dist_atob> < 60)
            <stops>=(<stops> + 1)
            if (<stops> > 3)
                <ped>:die
                break
            endif
            <ped>:AI_GiveOrder {
            name=Style_FollowPathCombat
            params={
            waypoint=m_holloway_road_far_9
            movement_desc=holloway_run
            threats=[ { name=hero init_danger=99999 min_danger=99999 } ]
            } }
        endif
    repeat
endscript


// One line of talk, with the camera on who, or from pos. It stays for a second and
// 0.4 more for each word.
script holloway_talk
    holloway_shot <...> frames=(60 + 24 * <words>)
endscript


// A shot without a word, if there is no text. frames must be a whole number: the game
// waits for exactly that one, and forever if it's missed.
script holloway_shot text="" who=world
    BlockWithSimpleCutscene {
        <...>
        targetid=<who>
        StreamAndText=<text>
        always_show_text
        dont_wait_for_stream
    }
endscript
