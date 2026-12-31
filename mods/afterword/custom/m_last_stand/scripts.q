// Holloway's Last Stand: ride against his lines and his Gatling gun with the Blackfeet and
// the Apaches, then ride him down and fight him alone on the mountain above Piper Lake.
m_last_stand_checkpoints = {
    assault = { checkpoint text=str_m_last_stand_assault restartnode=m_last_stand_start zone="z_outskirts" run=last_stand_assault }
    chase = { checkpoint text=str_m_last_stand_chase restartnode=m_last_stand_start_chase zone="z_outskirts" run=last_stand_chase }
    up = { checkpoint text=str_m_last_stand_up restartnode=m_last_stand_start_up zone="z_foothills" run=last_stand_up }
    duel = { checkpoint text=str_m_last_stand_duel restartnode=m_last_stand_start_duel zone="z_foothilln" run=last_stand_duel }
    sword = { checkpoint text=str_m_last_stand_sword restartnode=m_last_stand_start_sword zone="z_foothilln" run=last_stand_sword }
    grave = { checkpoint text=str_m_last_stand_grave restartnode=m_last_stand_start_grave zone="z_seplains" run=last_stand_grave }
}
last_stand_brave_health = 1500
last_stand_gunners_left = 3
last_stand_captain_health = 4500
// Where on the way Holloway is.
last_stand_way_next = 0
last_stand_rear = [
    { ped=m_last_stand_rear_1 horse=m_last_stand_rear_horse_1 }
    { ped=m_last_stand_rear_2 horse=m_last_stand_rear_horse_2 }
]
last_stand_middle = [
    { ped=m_last_stand_fad horse=m_last_stand_fad_horse }
    { ped=m_last_stand_mw horse=m_last_stand_mw_horse }
    { ped=m_last_stand_brave_6 horse=m_last_stand_brave_6_horse }
    { ped=m_last_stand_apache_6 horse=m_last_stand_apache_6_horse }
]
last_stand_west = [
    { ped=m_last_stand_brave_1 horse=m_last_stand_brave_1_horse }
    { ped=m_last_stand_brave_2 horse=m_last_stand_brave_2_horse }
    { ped=m_last_stand_brave_3 horse=m_last_stand_brave_3_horse }
    { ped=m_last_stand_brave_4 horse=m_last_stand_brave_4_horse }
    { ped=m_last_stand_brave_5 horse=m_last_stand_brave_5_horse }
]
last_stand_east = [
    { ped=m_last_stand_apache_1 horse=m_last_stand_apache_1_horse }
    { ped=m_last_stand_apache_2 horse=m_last_stand_apache_2_horse }
    { ped=m_last_stand_apache_3 horse=m_last_stand_apache_3_horse }
    { ped=m_last_stand_apache_4 horse=m_last_stand_apache_4_horse }
    { ped=m_last_stand_apache_5 horse=m_last_stand_apache_5_horse }
]
last_stand_one = [ m_last_stand_one_1 m_last_stand_one_2 m_last_stand_one_3 m_last_stand_one_4 m_last_stand_one_5 m_last_stand_one_6 ]
last_stand_two = [ m_last_stand_two_1 m_last_stand_two_2 m_last_stand_two_3 m_last_stand_two_4 m_last_stand_two_5 m_last_stand_two_6 m_last_stand_two_7 ]
last_stand_three = [ m_last_stand_three_1 m_last_stand_three_2 m_last_stand_three_3 m_last_stand_three_4 m_last_stand_three_5 m_last_stand_three_6 m_last_stand_three_7 m_last_stand_three_8 ]
last_stand_gunners = [ m_last_stand_gunner_1 m_last_stand_gunner_2 m_last_stand_gunner_3 ]
last_stand_sticks = [ m_last_stand_stick_1 m_last_stand_stick_2 m_last_stand_stick_3 m_last_stand_stick_4 ]
last_stand_ride = [
    m_last_stand_ride_01 m_last_stand_ride_02 m_last_stand_ride_03 m_last_stand_ride_04 m_last_stand_ride_05
    m_last_stand_ride_06 m_last_stand_ride_07 m_last_stand_ride_08 m_last_stand_ride_09 m_last_stand_ride_10
    m_last_stand_ride_11 m_last_stand_ride_12
]
last_stand_up_way = [
    m_last_stand_up_01 m_last_stand_up_02 m_last_stand_up_03 m_last_stand_up_04 m_last_stand_up_05
    m_last_stand_up_06 m_last_stand_up_07 m_last_stand_up_08 m_last_stand_up_09 m_last_stand_up_10
    m_last_stand_up_11 m_last_stand_up_12 m_last_stand_up_13 m_last_stand_up_14 m_last_stand_up_15
    m_last_stand_up_16 m_last_stand_up_17 m_last_stand_up_18 m_last_stand_up_19 m_last_stand_up_20
    m_last_stand_up_21
]
last_stand_last_ride = 11
last_stand_last_up = 20
last_stand_fast = { speed=34 point_arrival_distance=250.0 arrival_distance=250.0 }

last_stand_shot_above = { lockto=world pos=(13700.0, 560.0, -18250.0) quat=(-0.191681, -0.304729, 0.062751) fov=60.0 }
last_stand_shot_duel = { lockto=world pos=(12820.0, 850.0, -17930.0) quat=(-0.034494, -0.856572, 0.057751) fov=45.0 }
last_stand_shot_duel_colton = { lockto=world pos=(12370.0, 840.0, -18040.0) quat=(-0.029253, 0.849333, -0.047332) fov=45.0 }
last_stand_shot_end_captain = { lockto=world pos=(14072.0, 1022.0, -18472.0) quat=(-0.014091, -0.978590, 0.071660) fov=42.0 }
last_stand_shot_end_colton = { lockto=world pos=(14085.0, 1038.0, -18545.0) quat=(0.017412, 0.382615, 0.007212) fov=42.0 }
last_stand_shot_end_wide = { lockto=world pos=(13960.0, 1090.0, -18420.0) quat=(-0.081018, -0.902938, 0.195594) fov=60.0 }
last_stand_shot_grave = { lockto=world pos=(35560.0, -1150.0, -8640.0) quat=(-0.046649, -0.940100, 0.143455) fov=55.0 }
last_stand_shot_cross = { lockto=world pos=(35650.0, -1185.0, -8990.0) quat=(-0.059851, -0.121961, 0.007368) fov=42.0 }
last_stand_shot_mw = { lockto=world pos=(35670.0, -1180.0, -8770.0) quat=(-0.025342, -0.625397, 0.020329) fov=42.0 }
last_stand_shot_colton = { lockto=world pos=(35730.0, -1180.0, -8770.0) quat=(-0.025505, 0.544661, -0.016575) fov=42.0 }
last_stand_shot_ruins = { lockto=world pos=(35500.0, -1080.0, -8500.0) quat=(-0.041352, -0.918470, 0.099833) fov=60.0 }

script m_last_stand_DEINIT
    custom_mission_deinit
    killspawnedscript id=last_stand_scripts
    hide_mission_meter
    MapArrowHide
    if CompositeObjectExists last_stand_double
        last_stand_double:die
    endif
    hero:unhide
    hero:heroinfo_gettags { difficulty }
    change gun_difficulty=<difficulty>
    SetCOIMMaxDist max_dist=(Generic_COIM_Params.coim_max_distance)
    EndMusicTrack
endscript


// The start of every part.
script last_stand_begin
    killspawnedscript id=last_stand_scripts
    change gun_difficulty=insane
    SetCOIMMaxDist max_dist=9000
    Set_Current_Time time=afternoon
endscript


// --- The assault

// Colton comes from the north with the two chiefs, the Blackfeet from the west and the
// Apaches from the east. Holloway's men hold the slope, and one of them has the gun.
script last_stand_assault
    last_stand_begin
    // On Insane the Gatling gun leaves him five seconds in the open.
    change gun_difficulty=hard
    change last_stand_gunners_left=3
    last_stand_make peds=last_stand_one
    last_stand_to_area peds=last_stand_one area=[ last_stand_one_area ]
    last_stand_make peds=last_stand_two
    last_stand_to_area peds=last_stand_two area=[ last_stand_two_area ]
    spawnscriptlater last_stand_gun id=last_stand_scripts
    afterword_saddle_up
    last_stand_charge riders=last_stand_middle from=m_last_stand_middle_01 chiefs
    last_stand_charge riders=last_stand_west from=m_last_stand_west_01
    last_stand_charge riders=last_stand_east from=m_last_stand_east_01
    skatercam0:aimcamera_reset
    fadetoblack off time=0.5 no_wait
    StartMusicTrack track="music\vag\songs\LastBattle" loop
    last_stand_line who=m_last_stand_mw name=str_m_last_stand_mw text=str_m_last_stand_say_2
    last_stand_arrows peds=last_stand_one
    wait 5.5 seconds
    cm_objective text=str_m_last_stand_one_goal
    BlockUntilDead deathlist=last_stand_one
    last_stand_line who=m_last_stand_two_1 name=str_m_last_stand_holloway text=str_m_last_stand_say_1
    // Up the slope.
    last_stand_ride_on riders=last_stand_middle from=m_last_stand_upper_01
    last_stand_ride_on riders=last_stand_west from=m_last_stand_upper_01
    last_stand_ride_on riders=last_stand_east from=m_last_stand_upper_04
    last_stand_arrows peds=last_stand_two
    cm_objective text=str_m_last_stand_two_goal
    // The last of them, from behind the tent on the hill.
    last_stand_make peds=last_stand_three
    last_stand_to_area peds=last_stand_three area=[ last_stand_three_area ]
    BlockUntilDead deathlist=last_stand_two
    last_stand_arrows peds=last_stand_three
    cm_objective text=str_m_last_stand_three_goal
    BlockUntilDead deathlist=last_stand_three
    begin
        if (last_stand_gunners_left < 1)
            break
        endif
        wait 10 gameframes
    repeat
    killspawnedscript id=last_stand_scripts
    killspawnedscript id=custom_mission_arrows
    SetMapArrowTarget node=m_last_stand_gun_use
    MapArrowShow
    cm_objective text=str_m_last_stand_take_goal
    m_last_stand_gun_use:blockuntilaction action=str_m_last_stand_take
    MapArrowHide
    EndMusicTrack
    fadetoblack on time=0.4 alpha=1
    wait 0.5 seconds
    last_stand_gone_riders riders=last_stand_middle
    last_stand_gone_riders riders=last_stand_west
    last_stand_gone_riders riders=last_stand_east
endscript


// Three men, one after the other. The first is on the gun already, the others run to it from
// behind the tent.
script last_stand_gun
    Forced_create name=m_last_stand_gun
    <index>=0
    begin
        <ped>=(last_stand_gunners [ <index> ])
        Forced_create name=<ped>
        wait 1 gameframe
        <ped>:SetMapArrow type=mission_enemy
        <ped>:inventory_disabledisarm
        <ped>:aiinfo_disablecanbetakenhostage
        if (<index> > 0)
            last_stand_to_gun ped=<ped>
        endif
        if IsAlive name=<ped>
            <ped>:Teleport node=m_last_stand_gun_area
            <ped>:vision_setgainvisiondist distance=2000000
            <ped>:vision_setlosevisiondist distance=2000001
            <ped>:vision_setshape shape=sphere
            <ped>:AI_GiveOrder name=Style_AggressiveCombatNode_Locked params={ area_node_id=m_last_stand_gun_area threats=[ { name=hero init_danger=200 min_danger=20 } ] }
        endif
        begin
            if not IsAlive name=<ped>
                break
            endif
            if Ai_IsDead name=<ped>
                break
            endif
            wait 10 gameframes
        repeat
        change last_stand_gunners_left=(last_stand_gunners_left - 1)
        <index>=(<index> + 1)
        // The gun is silent for a while.
        wait 6 seconds
    repeat 3
endscript


script last_stand_to_gun
    GetNode m_last_stand_gun_side
    <there>=(<node>.pos)
    begin
        if not IsAlive name=<ped>
            return
        endif
        if Ai_IsDead name=<ped>
            return
        endif
        GetDistance objecta=<ped> posb=<there>
        if (<dist_atob> < 130)
            break
        endif
        <ped>:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=m_last_stand_gun_side movement_desc={ movement=run_fast } }
        wait 1.5 seconds
    repeat 20
endscript


// Horsemen who ride rounds on their side of the slope. The chiefs can't die, and only their
// guns do much harm, or the lines would fall without Colton.
script last_stand_charge
    GetArraySize <riders>
    <index>=0
    begin
        <man>=(<riders> [ <index> ])
        <ped>=(<man>.ped)
        last_stand_gone_one name=<ped>
        last_stand_gone_one name=(<man>.horse)
        Forced_CreateOnHorse name=<ped> horse=(<man>.horse)
        wait 1 gameframe
        if GotParam chiefs
            <ped>:aiinfo_setinvincible
            (<man>.horse):aiinfo_setinvincible
        else
            <ped>:aiinfo_sethealth last_stand_brave_health
            <ped>:inventory_init inventory={ inventory_rifle_noDamage }
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    last_stand_ride_on riders=<riders> from=<from>
endscript


script last_stand_ride_on
    GetArraySize <riders>
    <index>=0
    begin
        <man>=(<riders> [ <index> ])
        <ped>=(<man>.ped)
        if IsAlive name=<ped>
            if not Ai_IsDead name=<ped>
                <ped>:AI_GiveOrder name=Style_FollowPathCombat params={ waypoint=<from> movement_desc=last_stand_fast }
            endif
        endif
        <index>=(<index> + 1)
    repeat <array_size>
endscript


script last_stand_to_area
    GetArraySize <peds>
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        if IsAlive name=<ped>
            <ped>:AI_GiveOrder name=Style_Balanced params={ combat_areas=<area> }
        endif
        <index>=(<index> + 1)
    repeat <array_size>
endscript


// Riders who shoot at Colton as they ride.
script last_stand_come
    GetArraySize <riders>
    <index>=0
    begin
        <man>=(<riders> [ <index> ])
        <ped>=(<man>.ped)
        last_stand_gone_one name=<ped>
        last_stand_gone_one name=(<man>.horse)
        Forced_CreateOnHorse name=<ped> horse=(<man>.horse)
        wait 1 gameframe
        if IsAlive name=<ped>
            <ped>:SetMapArrow type=mission_enemy
            <ped>:AI_GiveOrder name=Style_FollowPathCombat params={ waypoint=<from> movement_desc=last_stand_fast on_foot_behavior_id=Style_Aggressive threats=[ { name=hero init_danger=99999 min_danger=99999 } ] }
        endif
        <index>=(<index> + 1)
        wait 0.6 seconds
    repeat <array_size>
endscript


// --- The chase

script last_stand_chase
    last_stand_begin
    last_stand_place node=m_last_stand_start_chase
    afterword_saddle_up
    last_stand_captain_rides way=last_stand_ride at=m_last_stand_ride_01
    last_stand_come riders=last_stand_rear from=m_last_stand_ride_03
    skatercam0:aimcamera_reset
    fadetoblack off time=0.4 no_wait
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    last_stand_line who=m_last_stand_captain name=str_m_last_stand_holloway text=str_m_last_stand_say_6 time=4
    cm_objective text=str_m_last_stand_chase_goal
    spawnscriptlater last_stand_throws id=last_stand_scripts
    last_stand_until_caught last=last_stand_last_ride
    killspawnedscript id=last_stand_scripts
    fadetoblack on time=0.4 alpha=1
    wait 0.5 seconds
    last_stand_gone_riders riders=last_stand_rear
    last_stand_gone peds=[ m_last_stand_captain m_last_stand_captain_horse ]
endscript


// The rocks at the foot stop a horse, so this starts above them.
script last_stand_up
    last_stand_begin
    last_stand_place node=m_last_stand_start_up zone="z_foothills"
    afterword_saddle_up
    last_stand_captain_rides way=last_stand_up_way at=m_last_stand_up_04 first=4 near=110 slower=10
    skatercam0:aimcamera_reset
    fadetoblack off time=0.4 no_wait
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    cm_objective text=str_m_last_stand_up_goal
    last_stand_until_caught last=last_stand_last_up
    killspawnedscript id=last_stand_scripts
    fadetoblack on time=0.4 alpha=1
    wait 0.5 seconds
    last_stand_off_horse
    last_stand_gone peds=[ m_last_stand_captain m_last_stand_captain_horse ]
endscript


script last_stand_captain_rides first=1 near=330 slower=0
    last_stand_gone peds=[ m_last_stand_captain m_last_stand_captain_horse ]
    Forced_CreateOnHorse name=m_last_stand_captain horse=m_last_stand_captain_horse
    wait 2 gameframes
    m_last_stand_captain_horse:Teleport node=<at> orient
    m_last_stand_captain:aiinfo_setinvincible
    m_last_stand_captain_horse:aiinfo_setinvincible
    m_last_stand_captain:aiinfo_disablecanbetakenhostage
    m_last_stand_captain:inventory_disabledisarm
    SetMapArrowTarget obj=m_last_stand_captain
    MapArrowShow
    change last_stand_way_next=<first>
    spawnscriptlater last_stand_flees params={ way=<way> near=<near> slower=<slower> } id=last_stand_scripts
endscript


// From one waypoint to the next, faster when Colton is close behind. On the narrow trail he
// has to keep near them (near), or he cuts a corner and stands against the rocks.
script last_stand_flees near=330 slower=0
    <arrival>=(<near> * 0.75)
    <still>=0
    m_last_stand_captain:obj_getposition
    <was>=<pos>
    GetArraySize <way>
    <again>=0
    begin
        if not IsAlive name=m_last_stand_captain
            break
        endif
        if (last_stand_way_next > (<array_size> - 1))
            m_last_stand_captain:StandIdle
            break
        endif
        GetNode (<way> [ last_stand_way_next ])
        <there>=(<node>.pos)
        GetDistance objecta=m_last_stand_captain posb=<there>
        <left>=<dist_atob>
        // Past it, if the one after it is nearer. Otherwise he turns back and rides in circles.
        if ((<near> > 200) && (last_stand_way_next < (<array_size> - 1)))
            GetNode (<way> [ (last_stand_way_next + 1) ])
            <there>=(<node>.pos)
            GetDistance objecta=m_last_stand_captain posb=<there>
            if (<dist_atob> < <left>)
                <left>=0
            endif
        endif
        if (<left> < <near>)
            change last_stand_way_next=(last_stand_way_next + 1)
            <again>=0
        else
            if (<again>=0)
                <again>=6
                GetDistance objecta=hero objectb=m_last_stand_captain
                <speed>=38
                if (<dist_atob> < 700)
                    <speed>=47
                endif
                if (<dist_atob> > 2000)
                    <speed>=32
                endif
                <speed>=(<speed> - <slower>)
                // Against a rock: back to the one before, and again.
                GetDistance objecta=m_last_stand_captain posb=<was>
                if (<dist_atob> < 25)
                    <still>=(<still> + 1)
                    if ((<still> > 2) && (last_stand_way_next > 1))
                        change last_stand_way_next=(last_stand_way_next - 1)
                        <still>=0
                    endif
                else
                    <still>=0
                endif
                m_last_stand_captain:obj_getposition
                <was>=<pos>
                m_last_stand_captain:AI_GiveOrder name=Behavior_FollowPath params={ waypoint=(<way> [ last_stand_way_next ]) movement_desc={ speed=<speed> point_arrival_distance=<arrival> arrival_distance=<arrival> tighter_animal_rotations } }
            endif
            <again>=(<again> - 1)
        endif
        wait 10 gameframes
    repeat
endscript


// Until he is at the end of the way and Colton close to him. Too far behind for ten
// seconds, and he is gone.
script last_stand_until_caught
    <late>=0
    wait 1 second
    begin
        GetDistance objecta=hero objectb=m_last_stand_captain
        if (<dist_atob> > 3500)
            if (<late>=0)
                cm_objective text=str_m_last_stand_far time=3
            endif
            <late>=(<late> + 1)
            if (<late> > 19)
                spawnscriptlater Failmission params={ FailMessage=str_m_last_stand_gone }
                block
            endif
        else
            <late>=0
            if (last_stand_way_next > <last>)
                if (<dist_atob> < 1100)
                    break
                endif
            endif
        endif
        wait 0.5 seconds
    repeat
endscript


// He lets a stick of dynamite fall behind him, which goes off when Colton should be there.
script last_stand_throws
    wait 5 seconds
    cm_objective text=str_m_last_stand_sticks
    <index>=0
    begin
        GetDistance objecta=hero objectb=m_last_stand_captain
        if (<dist_atob> < 1800)
            spawnscriptlater last_stand_stick params={ stick=(last_stand_sticks [ <index> ]) } id=last_stand_scripts
            <index>=(<index> + 1)
            if (<index> > 3)
                <index>=0
            endif
        endif
        wait 3.5 seconds
    repeat
endscript


script last_stand_stick
    m_last_stand_captain:obj_getposition
    <pos>=(<pos> + (0.0, 4.0, 0.0))
    Forced_create name=<stick>
    wait 1 gameframe
    <stick>:obj_setposition position=<pos>
    wait 1.8 seconds
    // Half his health on Insane, close by.
    CreateExplosion pos=<pos> damage=50
    kill name=<stick>
endscript


// --- The duel

script last_stand_duel
    last_stand_begin
    last_stand_place node=m_last_stand_start_duel
    last_stand_leave_horse
    // His rifle kills Colton with one shot on Insane.
    change gun_difficulty=normal
    last_stand_gone peds=[ m_last_stand_captain_duel ]
    Forced_create name=m_last_stand_captain_duel
    wait 1 gameframe
    last_stand_calm peds=[ m_last_stand_captain_duel ]
    skatercam0:aimcamera_reset
    wait 0.5 seconds
    fadetoblack off time=0.4
    afterword_say start with=m_last_stand_captain_duel who=m_last_stand_captain_duel last_stand_shot_duel text=str_m_last_stand_say_8 words=8
    afterword_say end with=m_last_stand_captain_duel who=hero last_stand_shot_duel_colton text=str_m_last_stand_say_9 words=9
    last_stand_gone peds=[ m_last_stand_captain_duel ]
    Forced_create name=m_last_stand_captain_duel
    wait 1 gameframe
    m_last_stand_captain_duel:aiinfo_sethealth last_stand_captain_health
    m_last_stand_captain_duel:inventory_disabledisarm
    set_mission_meter_target target=m_last_stand_captain_duel name=str_m_last_stand_holloway
    show_mission_meter
    StartMusicTrack track="music\vag\songs\BOSS_Hollister" loop
    m_last_stand_captain_duel:SetMapArrow type=mission_enemy
    cm_objective text=str_m_last_stand_duel_goal
    // First with the rifle.
    m_last_stand_captain_duel:inventory_init { inventory=inventory_last_stand_rifle }
    m_last_stand_captain_duel:AI_GiveOrder name=Style_Hollister params={ behavior_life_id=Behavior_DefaultLife combat_areas=[ last_stand_camp ] search_areas=[ last_stand_camp ] threats=[ { name=hero init_danger=99999 min_danger=99999 } ] }
    last_stand_worn_to left=3000
    // Then dynamite too, whenever Colton hides.
    last_stand_line who=m_last_stand_captain_duel name=str_m_last_stand_holloway text=str_m_last_stand_say_10 time=3
    m_last_stand_captain_duel:inventory_init { inventory=inventory_Hollister }
    m_last_stand_captain_duel:AI_GiveOrder name=Style_Hollister params={ behavior_life_id=Behavior_DefaultLife combat_areas=[ last_stand_camp ] search_areas=[ last_stand_camp ] threats=[ { name=hero init_danger=99999 min_danger=99999 } ] }
    last_stand_worn_to left=1800
    m_last_stand_captain_duel:aiinfo_setinvincible
    hide_mission_meter
    m_last_stand_captain_duel:inventory_init { inventory=inventory_fist }
    m_last_stand_captain_duel:AI_GiveOrder name=Behavior_FollowPath params={ waypoint=m_last_stand_top_01 movement_desc={ movement=run_fast point_arrival_distance=60 arrival_distance=60 } }
    cm_objective text=str_m_last_stand_follow_goal
    SetMapArrowTarget node=m_last_stand_colton_top
    MapArrowShow
    last_stand_reach node=m_last_stand_start_sword near=230
    MapArrowHide
    fadetoblack on time=0.3 alpha=1
    wait 0.4 seconds
    last_stand_gone peds=[ m_last_stand_captain_duel ]
endscript


script last_stand_worn_to
    begin
        m_last_stand_captain_duel:aiinfo_gethealth
        if (<health> < <left>)
            break
        endif
        wait 5 gameframes
    repeat
endscript


script last_stand_sword
    last_stand_begin
    last_stand_place node=m_last_stand_start_sword
    // On Insane the first cut would kill Colton. Like this it takes two.
    change gun_difficulty=normal
    last_stand_gone peds=[ m_last_stand_captain_duel ]
    Forced_create name=m_last_stand_captain_duel
    wait 1 gameframe
    m_last_stand_captain_duel:Teleport node=m_last_stand_captain_sword orient
    m_last_stand_captain_duel:aiinfo_sethealth 1800
    m_last_stand_captain_duel:inventory_init { inventory=inventory_last_stand_sword }
    m_last_stand_captain_duel:inventory_disabledisarm
    m_last_stand_captain_duel:SetMapArrow type=mission_enemy
    set_mission_meter_target target=m_last_stand_captain_duel name=str_m_last_stand_holloway
    show_mission_meter
    skatercam0:aimcamera_reset
    fadetoblack off time=0.3 no_wait
    StartMusicTrack track="music\vag\songs\BOSS_Hollister" loop
    last_stand_line who=m_last_stand_captain_duel name=str_m_last_stand_holloway text=str_m_last_stand_say_11 time=4
    wait 2.5 seconds
    m_last_stand_captain_duel:AI_GiveOrder name=Style_Aggressive_Unbound params={ threats=[ { name=hero init_danger=99999 min_danger=99999 } ] }
    cm_objective text=str_m_last_stand_sword_goal
    BlockUntilDead deathlist=[ m_last_stand_captain_duel ]
    hide_mission_meter
    EndMusicTrack
    wait 1 second
    last_stand_dies
endscript


// He sits there and works it out.
script last_stand_dies
    fadetoblack on time=0.5 alpha=1
    wait 0.6 seconds
    last_stand_gone peds=[ m_last_stand_captain_duel ]
    Forced_create name=m_last_stand_captain_duel
    wait 1 gameframe
    last_stand_calm peds=[ m_last_stand_captain_duel ]
    m_last_stand_captain_duel:inventory_init { inventory=inventory_fist }
    m_last_stand_captain_duel:Teleport node=m_last_stand_captain_end orient
    m_last_stand_captain_duel:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_male_streetsit_idle2 weight=1 } ] }
    // Not where the double stands, or he pushes him aside.
    hero:Teleport node=m_last_stand_top_11
    hero:hide
    last_stand_colton node=m_last_stand_colton_top
    wait 0.5 seconds
    fadetoblack off time=0.5 no_wait
    BlockWithSimpleCutscene start targetid=m_last_stand_captain_duel last_stand_shot_end_wide frames=100 dont_wait_for_stream donthideplayer
    last_stand_say who=m_last_stand_captain_duel last_stand_shot_end_captain text=str_m_last_stand_say_12 words=11
    last_stand_say who=last_stand_double last_stand_shot_end_colton text=str_m_last_stand_say_13 words=2
    last_stand_say who=m_last_stand_captain_duel last_stand_shot_end_captain text=str_m_last_stand_say_14 words=11
    last_stand_say who=last_stand_double last_stand_shot_end_colton text=str_m_last_stand_say_15 words=7
    last_stand_say who=m_last_stand_captain_duel last_stand_shot_end_captain text=str_m_last_stand_say_16 words=7
    last_stand_say who=last_stand_double last_stand_shot_end_colton text=str_m_last_stand_say_17 words=5
    BlockWithSimpleCutscene targetid=m_last_stand_captain_duel last_stand_shot_end_wide frames=120 dont_wait_for_stream donthideplayer
    fadetoblack on time=0.5 alpha=1
    BlockWithSimpleCutscene end targetid=m_last_stand_captain_duel last_stand_shot_end_wide frames=35 dont_wait_for_stream donthideplayer
    last_stand_gone peds=[ m_last_stand_captain_duel ]
    last_stand_double:die
    hero:unhide
endscript


// --- The grave

script last_stand_grave
    last_stand_begin
    last_stand_place node=m_last_stand_start_grave zone="z_seplains"
    hero:hide
    Forced_create name=m_last_stand_mw_end
    wait 1 gameframe
    last_stand_calm peds=[ m_last_stand_mw_end ]
    last_stand_colton node=m_last_stand_colton_end
    wait 0.5 seconds
    fadetoblack off time=0.6 no_wait
    last_stand_say start who=m_last_stand_mw_end last_stand_shot_ruins text=str_m_last_stand_say_18 words=8
    last_stand_say who=last_stand_double last_stand_shot_cross text=str_m_last_stand_say_19 words=8
    last_stand_say who=m_last_stand_mw_end last_stand_shot_mw text=str_m_last_stand_say_20 words=10
    last_stand_say who=last_stand_double last_stand_shot_colton text=str_m_last_stand_say_21 words=4
    last_stand_say who=m_last_stand_mw_end last_stand_shot_mw text=str_m_last_stand_say_22 words=2
    // Nobody explains it: the scene ends on the name.
    BlockWithSimpleCutscene targetid=last_stand_double last_stand_shot_cross frames=200 dont_wait_for_stream donthideplayer
    fadetoblack on time=0.6 alpha=1
    BlockWithSimpleCutscene end targetid=last_stand_double last_stand_shot_cross frames=40 dont_wait_for_stream donthideplayer
    last_stand_double:die
    hero:unhide
    skatercam0:aimcamera_reset
    fadetoblack off time=0.3
    // The success window stops the game, and with it the fade.
    wait 0.6 seconds
    cm_complete
endscript


// --- People

// Colton can't be told where to stand and look, so scenes have a double.
script last_stand_colton
    if CompositeObjectExists last_stand_double
        last_stand_double:die
    endif
    createped ped=last_stand_double profile=Ped_AfterwordColton
    wait 1 gameframe
    last_stand_double:aiinfo_setinvincible
    last_stand_double:Teleport node=<node> orient
    last_stand_double:StandIdle
endscript


script last_stand_make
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


script last_stand_calm
    GetArraySize <peds>
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        <ped>:agent_initfactions faction_set=faction_generic_friend
        <ped>:aiinfo_setinvincible
        <ped>:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_Idle weight=1 } ] }
        <index>=(<index> + 1)
    repeat <array_size>
endscript


script last_stand_gone
    GetArraySize <peds>
    <index>=0
    begin
        last_stand_gone_one name=(<peds> [ <index> ])
        <index>=(<index> + 1)
    repeat <array_size>
endscript


// Not with a list: one with a variable in it hangs the game.
script last_stand_gone_one
    if IsCreated <name>
        kill name=<name>
    endif
endscript


script last_stand_gone_riders
    GetArraySize <riders>
    <index>=0
    begin
        <man>=(<riders> [ <index> ])
        last_stand_gone_one name=(<man>.ped)
        last_stand_gone_one name=(<man>.horse)
        <index>=(<index> + 1)
    repeat <array_size>
endscript


script last_stand_arrows
    killspawnedscript id=custom_mission_arrows
    spawnscriptlater SetMapArrowGroup params={ group=<peds> } id=custom_mission_arrows
endscript


// The checkpoint puts Colton in his place only after a retry. When one part follows another,
// this does, behind a black screen, and loads the land there first if it is another zone.
script last_stand_place
    <spot>=<node>
    GetNode <node>
    <there>=(<node>.pos)
    GetDistance objecta=hero posb=<there>
    if (<dist_atob> > 60)
        if GotParam zone
            BeginUnloadUnlinkedZones zone=<zone>
            wait 2 gameframes
            EndUnloadUnlinkedZones zone=<zone>
            StartPakLoad zone=<zone>
            FinishPendingZoneLoads
        endif
        hero:Teleport node=<spot> orient
        wait 5 gameframes
    endif
endscript


// Down the trail, or it stands in the scene.
script last_stand_leave_horse
    if CompositeObjectExists herohorse
        herohorse:Teleport node=m_last_stand_up_18
    endif
endscript


script last_stand_off_horse
    if hero:ride_getmountid
        hero:DismountRequested
        wait 2 seconds
    endif
endscript


script last_stand_reach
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


// A line while the game goes on.
script last_stand_line time=5
    spawnscriptlater HUD_objective_dialog params={ character_name=<name> text=<text> Speaker=<who> wait_time=<time> }
endscript


// A line in a scene: a second, and 0.4 more for each word.
script last_stand_say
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
