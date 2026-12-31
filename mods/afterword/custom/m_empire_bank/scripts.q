// The Empire Bank: into town, Soapy keeps the teller busy while Colton opens the safe in the
// cellar, then out through the guards and out of town with Chavez.
m_empire_bank_checkpoints = {
    town = {
        checkpoint
        text = str_m_empire_bank_town
        restartnode = m_empire_bank_out
        zone = "z_lveast"
        run = empire_bank_town
    }
    inside = {
        checkpoint
        text = str_m_empire_bank_inside
        restartnode = m_empire_bank_start
        zone = "z_lvwest"
        run = empire_bank_inside
    }
    guards = {
        checkpoint
        text = str_m_empire_bank_guards
        restartnode = m_empire_bank_start_guards
        zone = "z_lvwest"
        run = empire_bank_guards
    }
    ride = {
        checkpoint
        text = str_m_empire_bank_ride
        restartnode = m_empire_bank_start_ride
        zone = "z_lvwest"
        run = empire_bank_ride
    }
}
empire_bank_first = [ m_empire_bank_guard_1 m_empire_bank_guard_2 m_empire_bank_guard_3 m_empire_bank_guard_4 ]
empire_bank_more = [
    m_empire_bank_more_1 m_empire_bank_more_2 m_empire_bank_more_3
    m_empire_bank_more_4 m_empire_bank_more_5
]
empire_bank_riders = [
    { ped=m_empire_bank_rider_1 horse=m_empire_bank_horse_1 }
    { ped=m_empire_bank_rider_2 horse=m_empire_bank_horse_2 }
    { ped=m_empire_bank_rider_3 horse=m_empire_bank_horse_3 }
]

// From the hall: the camera would be behind the bars of the counter.
empire_bank_shot = { lockto=world pos=(4570.0, -35.0, -1625.0) quat=(-0.042347, 0.503350, -0.024708) fov=50.0 }

script m_empire_bank_DEINIT
    custom_mission_deinit
    killspawnedscript id=empire_bank_scripts
    MapArrowHide
    EndMusicTrack
endscript


// From the place where Chavez waits, below the town.
script empire_bank_town
    afterword_saddle_up
    SetMapArrowTarget node=m_empire_bank_start
    MapArrowShow
    cm_objective text=str_m_empire_bank_town_goal
    empire_bank_reach node=m_empire_bank_start near=250
    MapArrowHide
endscript


script empire_bank_inside
    Forced_create name=m_empire_bank_soapy
    Forced_create name=m_empire_bank_teller
    // The guards by the door don't know yet.
    Forced_create name=m_empire_bank_guard_1
    Forced_create name=m_empire_bank_guard_2
    wait 1 gameframe
    m_empire_bank_soapy:aiinfo_setinvincible
    m_empire_bank_teller:aiinfo_setinvincible
    empire_bank_talking who=m_empire_bank_soapy
    m_empire_bank_teller:StandIdle
    empire_bank_calm who=m_empire_bank_guard_1
    empire_bank_calm who=m_empire_bank_guard_2
    SetMapArrowTarget obj=m_empire_bank_soapy
    MapArrowShow
    cm_objective text=str_m_empire_bank_inside_goal
    empire_bank_reach node=m_empire_bank_hall near=300
    afterword_say start with=m_empire_bank_soapy who=m_empire_bank_soapy empire_bank_shot text=str_m_empire_bank_say_1 words=9
    afterword_say with=m_empire_bank_soapy who=m_empire_bank_teller empire_bank_shot text=str_m_empire_bank_say_2 words=7
    afterword_say end with=m_empire_bank_soapy who=m_empire_bank_soapy empire_bank_shot text=str_m_empire_bank_say_3 words=10
    empire_bank_talking who=m_empire_bank_soapy
    SetMapArrowTarget node=m_empire_bank_down
    cm_objective text=str_m_empire_bank_safe_goal
    m_empire_bank_down:blockuntilaction action=str_m_empire_bank_go_down
    MapArrowHide
    empire_bank_steps to=m_empire_bank_cellar
    cm_objective text=str_m_empire_bank_blow_goal
    m_empire_bank_charge:blockuntilaction action=str_m_empire_bank_plant
    cm_objective text=str_m_empire_bank_back_goal time=4
    m_empire_bank_teller:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_Cower weight=1 } ] }
    wait 5 seconds
    GetNode m_empire_bank_charge
    CreateExplosion {
        pos=(<node>.pos)
        damage=60
        detonation_delay=0
        full_damage_radius=80
        reduced_damage_radius=160
    }
    empire_bank_open
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    cm_objective text=str_m_empire_bank_take_goal
    m_empire_bank_charge:blockuntilaction action=str_m_empire_bank_take
    cm_objective text=str_m_empire_bank_up_goal
    m_empire_bank_up:blockuntilaction action=str_m_empire_bank_go_up
    empire_bank_steps to=m_empire_bank_hall_back
endscript


script empire_bank_guards
    empire_bank_open
    if not IsAlive name=m_empire_bank_soapy
        Forced_create name=m_empire_bank_soapy
        wait 1 gameframe
        m_empire_bank_soapy:aiinfo_setinvincible
    endif
    // Only a customer.
    m_empire_bank_soapy:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_Cower weight=1 } ] }
    cm_objective text=str_m_empire_bank_guards_goal
    GetArraySize empire_bank_first
    <index>=0
    begin
        <ped>=(empire_bank_first [ <index> ])
        if not IsAlive name=<ped>
            Forced_create name=<ped>
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    wait 1 gameframe
    empire_bank_wake who=m_empire_bank_guard_1
    empire_bank_wake who=m_empire_bank_guard_2
    killspawnedscript id=custom_mission_arrows
    spawnscriptlater SetMapArrowGroup params={ group=empire_bank_first } id=custom_mission_arrows
    afterword_send peds=empire_bank_first at=hero
    BlockUntilDead deathlist=empire_bank_first
    wait 1 second
    cm_objective text=str_m_empire_bank_more
    afterword_create peds=empire_bank_more
    afterword_send peds=empire_bank_more at=hero
    BlockUntilDead deathlist=empire_bank_more
    killspawnedscript id=custom_mission_arrows
    wait 1 second
    empire_bank_talking who=m_empire_bank_soapy
    afterword_say start end with=m_empire_bank_soapy who=m_empire_bank_soapy empire_bank_shot text=str_m_empire_bank_say_4 words=7
    empire_bank_chavez
    m_empire_bank_chavez:StandIdle
    SetMapArrowTarget obj=m_empire_bank_chavez
    MapArrowShow
    cm_objective text=str_m_empire_bank_out_goal
    empire_bank_reach node=m_empire_bank_start_ride near=300
endscript


script empire_bank_ride
    killspawnedscript id=empire_bank_scripts
    afterword_saddle_up
    empire_bank_chavez
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    // Not a combat style: with that he stops to shoot at the riders.
    m_empire_bank_chavez:AI_GiveOrder name=Behavior_FollowPath params={ waypoint=m_empire_bank_way_01 movement_desc={ speed=30 point_arrival_distance=150.0 arrival_distance=150.0 } }
    SetMapArrowTarget obj=m_empire_bank_chavez
    MapArrowShow
    cm_objective text=str_m_empire_bank_ride_goal
    spawnscriptlater empire_bank_chase id=empire_bank_scripts
    spawnscriptlater empire_bank_block id=empire_bank_scripts
    empire_bank_reach node=m_empire_bank_end near=500
    killspawnedscript id=empire_bank_scripts
    MapArrowHide
    fadetoblack on time=0.5 alpha=1
    wait 0.6 seconds
    EndMusicTrack
    empire_bank_clear
    if hero:ride_getmountid
        hero:DismountRequested
        wait 2 seconds
    endif
    hero:Teleport node=m_empire_bank_end orient
    Forced_create name=m_empire_bank_chavez_end
    Forced_create name=m_empire_bank_soapy_end
    wait 2 gameframes
    empire_bank_talking who=m_empire_bank_chavez_end
    empire_bank_talking who=m_empire_bank_soapy_end
    wait 0.5 seconds
    fadetoblack off time=0.5
    afterword_say start with=m_empire_bank_chavez_end who=m_empire_bank_chavez_end text=str_m_empire_bank_say_5 words=7
    afterword_say with=m_empire_bank_soapy_end who=m_empire_bank_soapy_end text=str_m_empire_bank_say_6 words=9
    afterword_say with=m_empire_bank_soapy_end who=hero text=str_m_empire_bank_say_7 words=6
    afterword_say end with=m_empire_bank_soapy_end who=m_empire_bank_soapy_end text=str_m_empire_bank_say_8 words=8
    cm_complete
endscript


// Between the bank and its cellar.
script empire_bank_steps
    fadetoblack on time=0.4 alpha=1
    wait 0.5 seconds
    hero:Teleport node=<to> orient
    wait 0.5 seconds
    fadetoblack off time=0.5
endscript


// Until Colton is there.
script empire_bank_reach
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


script empire_bank_talking
    <who>:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
endscript


// On the enemy's side, but not yet: nobody can be hurt before the safe is open.
script empire_bank_calm
    <who>:agent_initfactions faction_set=faction_generic_friend
    <who>:aiinfo_setinvincible
    <who>:StandIdle
endscript


script empire_bank_wake
    <who>:aiinfo_setinvincible off
    <who>:agent_initfactions faction_set=faction_generic_enemy
endscript


// The door off the safe.
script empire_bank_open
    kill name=m_empire_bank_door
    kill name=m_empire_bank_front
    kill name=m_empire_bank_dial
endscript


script empire_bank_chavez
    if not IsAlive name=m_empire_bank_chavez
        Forced_CreateOnHorse name=m_empire_bank_chavez horse=m_empire_bank_chavez_horse
        wait 1 gameframe
        m_empire_bank_chavez:aiinfo_setinvincible
        m_empire_bank_chavez_horse:aiinfo_setinvincible
    endif
endscript


script empire_bank_chase
    wait 3 seconds
    GetArraySize empire_bank_riders
    <index>=0
    begin
        <man>=(empire_bank_riders [ <index> ])
        <ped>=(<man>.ped)
        Forced_CreateOnHorse name=<ped> horse=(<man>.horse)
        wait 1 gameframe
        <ped>:AI_GiveOrder name=Style_FollowPathCombat params={ waypoint=m_empire_bank_way_01 movement_desc={ speed=36 point_arrival_distance=150.0 arrival_distance=150.0 } on_foot_behavior_id=Style_Aggressive threats=[ { name=hero init_danger=20000 min_danger=20000 } ] }
        <index>=(<index> + 1)
        wait 1 second
    repeat <array_size>
endscript


// Two rifles beside the road, halfway.
script empire_bank_block
    empire_bank_reach node=m_empire_bank_way_05 near=600
    Forced_create name=m_empire_bank_block_1
    Forced_create name=m_empire_bank_block_2
    wait 1 gameframe
    afterword_send peds=[ m_empire_bank_block_1 m_empire_bank_block_2 ] at=hero
endscript


// Nobody is left when the three of them talk.
script empire_bank_clear
    <peds>=[
        m_empire_bank_chavez m_empire_bank_chavez_horse
        m_empire_bank_rider_1 m_empire_bank_rider_2 m_empire_bank_rider_3
        m_empire_bank_horse_1 m_empire_bank_horse_2 m_empire_bank_horse_3
        m_empire_bank_block_1 m_empire_bank_block_2
    ]
    GetArraySize <peds>
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        if IsAlive name=<ped>
            kill name=<ped>
        endif
        <index>=(<index> + 1)
    repeat <array_size>
endscript
