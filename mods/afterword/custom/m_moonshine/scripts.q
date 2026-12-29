// Moonshine, after a mission of the PSP game: a moonshiner is dragged to Empire's jail
// and made to talk, then five stills burn. The third one is a trap.
m_moonshine_checkpoints = {
    arrest = { checkpoint text=str_m_moonshine_arrest restartnode=m_moonshine_start zone="z_lveast" run=moonshine_arrest }
    talk = { checkpoint text=str_m_moonshine_talk restartnode=m_moonshine_start_talk zone="z_lveast" run=moonshine_talk }
    first = { checkpoint text=str_m_moonshine_ride restartnode=m_moonshine_start zone="z_lveast" run=moonshine_first }
    first_still = { checkpoint text=str_m_moonshine_still restartnode=m_moonshine_start_1 zone="z_foothilln" run=moonshine_first_still }
    second = { checkpoint text=str_m_moonshine_ride restartnode=m_moonshine_start_1 zone="z_foothilln" run=moonshine_second }
    second_still = { checkpoint text=str_m_moonshine_still restartnode=m_moonshine_start_2 zone="z_canyonw" run=moonshine_second_still }
    third = { checkpoint text=str_m_moonshine_ride restartnode=m_moonshine_start_2 zone="z_canyonw" run=moonshine_third }
    third_still = { checkpoint text=str_m_moonshine_still restartnode=m_moonshine_start_3 zone="z_badlands" run=moonshine_third_still }
    escape = { checkpoint text=str_m_moonshine_escape restartnode=m_moonshine_start_escape zone="z_badlands" run=moonshine_escape }
    fourth = { checkpoint text=str_m_moonshine_ride restartnode=m_moonshine_start_fourth zone="z_badlands" run=moonshine_fourth }
    fourth_still = { checkpoint text=str_m_moonshine_still restartnode=m_moonshine_start_4 zone="z_canyonm" run=moonshine_fourth_still }
    last = { checkpoint text=str_m_moonshine_ride restartnode=m_moonshine_start_4 zone="z_canyonm" run=moonshine_last }
    last_still = { checkpoint text=str_m_moonshine_still restartnode=m_moonshine_start_5 zone="z_canyonm" run=moonshine_last_still }
}
// Seconds from the lit fuse to the end of the mine, and to the end of the fourth still.
moonshine_fuse_time = 25
moonshine_shift_time = 100
moonshine_left = 100
moonshine_buyers = [ m_moonshine_buyer m_moonshine_friend_1 m_moonshine_friend_2 ]
moonshine_street = [ m_moonshine_street_1 m_moonshine_street_2 m_moonshine_gap_1 m_moonshine_gap_2 ]
moonshine_river = [ m_moonshine_river_1 m_moonshine_river_2 m_moonshine_north_1 m_moonshine_north_2 ]
moonshine_roof = [ m_moonshine_roof_1 m_moonshine_roof_2 ]
moonshine_guards_1 = [ m_moonshine_guard_11 m_moonshine_guard_12 m_moonshine_guard_13 m_moonshine_guard_14 m_moonshine_guard_15 ]
moonshine_guards_2 = [ m_moonshine_guard_21 m_moonshine_guard_22 m_moonshine_guard_23 m_moonshine_guard_24 m_moonshine_guard_25 ]
moonshine_guards_3 = [ m_moonshine_guard_31 m_moonshine_guard_32 m_moonshine_guard_33 m_moonshine_guard_34 m_moonshine_guard_35 ]
moonshine_guards_4 = [ m_moonshine_guard_41 m_moonshine_guard_42 m_moonshine_guard_43 m_moonshine_guard_44 m_moonshine_guard_45 ]
moonshine_guards_5 = [ m_moonshine_guard_51 m_moonshine_guard_52 m_moonshine_guard_53 m_moonshine_guard_54 m_moonshine_guard_55 ]

moonshine_shot_slap = { lockto=world pos=(6775.0, -88.0, -1540.0) quat=(-0.085761, -0.430100, 0.041087) fov=50.0 }
moonshine_shot_deputy = { lockto=world pos=(6835.0, -92.0, -1515.0) quat=(-0.007957, 0.185409, -0.001501) fov=40.0 }
moonshine_shot_man = { lockto=world pos=(6850.0, -98.0, -1530.0) quat=(-0.056697, -0.188792, 0.010919) fov=45.0 }
moonshine_shot_boss = { lockto=world pos=(27650.0, -1262.0, -11590.0) quat=(-0.015241, -0.746337, 0.017101) fov=50.0 }
moonshine_shot_mouth = { lockto=world pos=(27490.0, -1240.0, -11570.0) quat=(0.008850, 0.831264, 0.013240) fov=60.0 }

script m_moonshine_DEINIT
    custom_mission_deinit
    killspawnedscript id=moonshine_scripts
    killspawnedscript name=pex_timer
    moonshine_no_double
    hide_mission_meter
    MapArrowHide
    // The barrier in the jail's door, which moonshine_open_jail took away.
    Forced_create name=Z_LVEast_AR_NM_Fix52
    Forced_create name=Z_LVEast_AR_NM_Fix60
    EndMusicTrack
endscript


script moonshine_open_jail
    kill name=Z_LVEast_AR_NM_Fix52
    kill name=Z_LVEast_AR_NM_Fix60
endscript


// Grab the man who sells it, and get him to the jail alive. Friends and invincible people
// can't be grabbed, so he has a lot of health: he catches the bullets meant for Colton.
script moonshine_arrest
    moonshine_open_jail
    Forced_create name=m_moonshine_seller
    Forced_create name=m_moonshine_deputy
    moonshine_make peds=moonshine_buyers
    m_moonshine_seller:aiinfo_sethealth 100000
    m_moonshine_seller:agent_initfactions faction_set=faction_generic_enemy
    spawnscriptlater FailIfDead params={ name=m_moonshine_seller FailMessage=str_m_moonshine_dead stage=arrest } id=moonshine_scripts
    m_moonshine_seller:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
    m_moonshine_deputy:aiinfo_setinvincible
    m_moonshine_deputy:StandIdle
    moonshine_calm peds=moonshine_buyers
    SetMapArrowTarget node=m_moonshine_seller
    MapArrowShow
    cm_objective text=str_m_moonshine_grab_goal
    spawnscriptlater HUD_instruct params={ title=str_m_moonshine_grab_title text=str_m_moonshine_grab_help time=5 }
    spawnscriptlater moonshine_shots_fired id=moonshine_scripts
    BlockUntilEvent type=Broadcast_Grabbed details={ subject=m_moonshine_seller attacker=hero }
    m_moonshine_seller:AI_GiveOrder name=Behavior_Cower
    StartMusicTrack track="music\vag\songs\R3Resistance" loop
    moonshine_wake peds=moonshine_buyers
    SetMapArrowTarget node=m_moonshine_jail_door
    cm_objective text=str_m_moonshine_drag_goal
    spawnscriptlater moonshine_ambush id=moonshine_scripts
    moonshine_brought to=m_moonshine_deputy near=250
    moonshine_line who=m_moonshine_deputy name=str_m_moonshine_deputy text=str_m_moonshine_say_1
    SetMapArrowTarget node=m_moonshine_cell
    // The objective would push his words off the screen.
    wait 5 seconds
    cm_objective text=str_m_moonshine_cell_goal
    moonshine_brought to=m_moonshine_cell near=150
    MapArrowHide
endscript


script moonshine_shots_fired
    BlockUntilEvent type=broadcast_shotfired details={ attacker=hero }
    moonshine_wake peds=moonshine_buyers
endscript


// Until the moonshiner is there, whoever carries him.
script moonshine_brought
    begin
        GetDistance objecta=m_moonshine_seller objectb=<to>
        if (<dist_atob> < <near>)
            break
        endif
        wait 10 gameframes
    repeat
endscript


// The rest of the gang, as Colton gets closer to the jail.
script moonshine_ambush
    wait 2 seconds
    moonshine_make peds=moonshine_street
    afterword_send peds=moonshine_street at=hero
    moonshine_brought to=m_moonshine_jail_door near=1050
    moonshine_make peds=moonshine_roof
    moonshine_roof_orders
    moonshine_make peds=moonshine_river
    afterword_send peds=moonshine_river at=hero
endscript


// They stay up there.
script moonshine_roof_orders
    m_moonshine_roof_1:navigation_pauseverticalmovement
    m_moonshine_roof_2:navigation_pauseverticalmovement
    m_moonshine_roof_1:AI_GiveOrder name=Behavior_AutoFire params={ object=hero }
    m_moonshine_roof_2:AI_GiveOrder name=Behavior_AutoFire params={ object=hero }
endscript


// Three slaps in the cell. The melee animation without a knife, from right to left and
// back, as in the PSP game.
script moonshine_talk
    killspawnedscript id=moonshine_scripts
    fadetoblack on time=0.4 alpha=1
    wait 0.5 seconds
    EndMusicTrack
    moonshine_open_jail
    moonshine_gone peds=[ m_moonshine_seller m_moonshine_deputy ]
    moonshine_gone peds=moonshine_buyers
    moonshine_gone peds=moonshine_street
    moonshine_gone peds=moonshine_river
    moonshine_gone peds=moonshine_roof
    hero:Teleport node=m_moonshine_start_talk orient
    Forced_create name=m_moonshine_tied
    Forced_create name=m_moonshine_deputy_cell
    wait 2 gameframes
    m_moonshine_tied:aiinfo_setinvincible
    m_moonshine_tied:aiinfo_disablecanbetakenhostage
    m_moonshine_tied:agent_initfactions faction_set=faction_generic_friend
    moonshine_sit
    spawnscriptlater moonshine_pin id=moonshine_scripts
    m_moonshine_deputy_cell:aiinfo_setinvincible
    m_moonshine_deputy_cell:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
    wait 0.5 seconds
    fadetoblack off time=0.5
    afterword_say start with=m_moonshine_deputy_cell who=m_moonshine_deputy_cell moonshine_shot_deputy text=str_m_moonshine_say_2 words=7
    moonshine_sit
    BlockWithSimpleCutscene end targetid=m_moonshine_tied moonshine_shot_man frames=100 dont_wait_for_stream donthideplayer
    hero:unhide
    moonshine_sit
    cm_objective text=str_m_moonshine_talk_goal
    moonshine_slap anim=Gun_Knife_SlashL text=str_m_moonshine_say_3 words=10
    moonshine_slap anim=Gun_Knife_SlashR text=str_m_moonshine_say_4 words=9
    moonshine_slap anim=Gun_Knife_SlashL text=str_m_moonshine_say_5 words=14
    afterword_say start with=m_moonshine_deputy_cell who=m_moonshine_deputy_cell moonshine_shot_deputy text=str_m_moonshine_say_6 words=7
    afterword_say end with=m_moonshine_deputy_cell who=m_moonshine_deputy_cell moonshine_shot_deputy text=str_m_moonshine_say_7 words=17
    // Out of the jail, where there is room for a horse.
    fadetoblack on time=0.4 alpha=1
    wait 0.5 seconds
    killspawnedscript name=moonshine_pin
    moonshine_gone peds=[ m_moonshine_tied m_moonshine_deputy_cell ]
    hero:Teleport node=m_moonshine_start orient
    skatercam0:aimcamera_reset
    fadetoblack off time=0.5
endscript


script moonshine_sit
    m_moonshine_tied:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Enemy_Sit_Idle weight=1 } ] }
endscript


// Tied to the chair: Colton would push him around the cell.
script moonshine_pin
    GetNode m_moonshine_tied
    <pos>=(<node>.pos)
    begin
        if not IsAlive name=m_moonshine_tied
            break
        endif
        m_moonshine_tied:obj_setposition position=<pos>
        wait 1 gameframe
    repeat
endscript


script moonshine_slap
    m_moonshine_chair_use:blockuntilaction action=str_m_moonshine_hit
    spawnscriptlater moonshine_slap_act params={ anim=<anim> } id=moonshine_scripts
    // The one in front of the man is a double.
    afterword_say start end with=m_moonshine_tied who=m_moonshine_tied moonshine_shot_slap text=<text> words=<words>
    killspawnedscript name=moonshine_slap_act
    moonshine_no_double
    moonshine_sit
endscript


script moonshine_slap_act
    moonshine_double node=m_moonshine_slap
    moonshine_double:AI_GiveOrder name=Behavior_CustomAnim params={ anim=<anim> }
    wait 0.3 seconds
    m_moonshine_tied:obj_playsound WWW_Knife_Swish_01 vol=80 pitch=110
    m_moonshine_tied:AI_GiveOrder name=Behavior_CustomAnim params={ anim=Ped_Enemy_Sit_Hit_Front }
    wait 1 seconds
    moonshine_sit
endscript


// Colton's double at a node, for a scene.
script moonshine_double
    moonshine_no_double
    createped ped=moonshine_double profile=Ped_AfterwordColton
    wait 1 gameframe
    moonshine_double:aiinfo_setinvincible
    moonshine_double:Teleport node=<node> orient
endscript


script moonshine_no_double
    if CompositeObjectExists moonshine_double
        moonshine_double:die
    endif
endscript


script moonshine_first
    moonshine_ride still=m_moonshine_still_1 near=900 text=str_m_moonshine_ride_1
endscript


script moonshine_second
    moonshine_ride still=m_moonshine_still_2 near=1800 text=str_m_moonshine_ride_2
endscript


script moonshine_third
    moonshine_ride still=m_moonshine_mine_door near=1300 text=str_m_moonshine_ride_3
endscript


// Irish's man is on his way to warn them.
script moonshine_fourth
    spawnscriptlater pex_timer params={ time=moonshine_shift_time fail_message=str_m_moonshine_moved title=str_m_moonshine_time } id=moonshine_scripts
    moonshine_ride still=m_moonshine_still_4 near=1400 text=str_m_moonshine_ride_4
    killspawnedscript name=pex_timer
    hide_mission_meter
endscript


script moonshine_last
    moonshine_ride still=m_moonshine_still_5 near=1500 text=str_m_moonshine_ride_5
endscript


script moonshine_ride
    if not hero:ride_getmountid
        if not CompositeObjectExists herohorse
            hero:CreatePedlifeHorse
        endif
    endif
    SetMapArrowTarget node=<still>
    MapArrowShow
    cm_objective text=<text>
    moonshine_reach node=<still> near=<near>
endscript


// Until Colton is there.
script moonshine_reach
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


script moonshine_first_still
    spawnscriptlater HUD_instruct params={ title=str_m_moonshine_bomb_title text=str_m_moonshine_bomb_help time=6 }
    moonshine_destroy {
        still=m_moonshine_still_1
        peds=moonshine_guards_1
        text=str_m_moonshine_still_1
        parts=[ m_moonshine_fire_1 m_moonshine_pot_1 m_moonshine_worm_1 m_moonshine_crates_1 ]
    }
endscript


script moonshine_second_still
    moonshine_destroy {
        still=m_moonshine_still_2
        peds=moonshine_guards_2
        text=str_m_moonshine_still_2
        parts=[ m_moonshine_fire_2 m_moonshine_pot_2 m_moonshine_worm_2 m_moonshine_crates_2 ]
    }
endscript


script moonshine_fourth_still
    moonshine_destroy {
        still=m_moonshine_still_4
        peds=moonshine_guards_4
        text=str_m_moonshine_still_4
        parts=[ m_moonshine_fire_4 m_moonshine_pot_4 m_moonshine_worm_4 m_moonshine_crates_4 ]
    }
endscript


script moonshine_last_still
    Forced_CreateOnHorse name=m_moonshine_irish horse=m_moonshine_irish_horse
    wait 1 gameframe
    m_moonshine_irish:aiinfo_sethealth 1200
    m_moonshine_irish:AI_GiveOrder name=Style_FollowPathCombat params={ waypoint=m_moonshine_ring_01 movement_desc={ speed=24 point_arrival_distance=120.0 arrival_distance=120.0 } on_foot_behavior_id=Style_Aggressive threats=[ { name=hero init_danger=20000 min_danger=20000 } ] }
    CreateMarker parent_id=m_moonshine_irish pedname=str_m_moonshine_irish no_modifier
    moonshine_destroy {
        still=m_moonshine_still_5
        peds=moonshine_guards_5
        text=str_m_moonshine_still_5
        parts=[ m_moonshine_fire_5 m_moonshine_pot_5 m_moonshine_worm_5 m_moonshine_crates_5 ]
    }
    if IsAlive name=m_moonshine_irish
        SetMapArrowTarget node=m_moonshine_irish
        MapArrowShow
        cm_objective text=str_m_moonshine_irish_goal
        BlockUntilDead deathlist=[ m_moonshine_irish ]
    endif
    MapArrowHide
    EndMusicTrack
    wait 2 seconds
    cm_complete
endscript


// The guards, and a still that only a whiskey bomb hurts. Three of them destroy it.
script moonshine_destroy
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    moonshine_make peds=<peds>
    afterword_send peds=<peds> at=hero
    SetMapArrowTarget node=<still>
    MapArrowShow
    cm_objective text=<text>
    change moonshine_left=100
    Create_mission_meter_placeholder health=100 name=str_m_moonshine_meter
    show_mission_meter
    begin
        BlockUntilEvent type=broadcast_molotovexplosion
        <where>=(<data>.position)
        GetDistance objecta=<still> posb=<where>
        if (<dist_atob> < 150)
            change moonshine_left=(moonshine_left - 34)
            mission_meter_damage damage=34
        endif
        if (moonshine_left < 1)
            break
        endif
    repeat
    wait 0.7 seconds
    hide_mission_meter
    MapArrowHide
    GetNode <still>
    <pos>=(<node>.pos)
    CreateExplosion pos=<pos> damage=150 detonation_delay=0 full_damage_radius=120 reduced_damage_radius=260
    GetArraySize <parts>
    <index>=0
    begin
        kill name=(<parts> [ <index> ])
        <index>=(<index> + 1)
    repeat <array_size>
    CreateMolotovExplosion pos=<pos> cell_id=(<node>.cell_id) fireLifetime=20
    wait 3 seconds
endscript


// It stands at the end of the old mine in the Badlands, and Irish knows who is coming.
script moonshine_third_still
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    moonshine_make peds=moonshine_guards_3
    afterword_send peds=[ m_moonshine_guard_31 m_moonshine_guard_32 ] at=hero
    SetMapArrowTarget node=m_moonshine_still_3
    MapArrowShow
    cm_objective text=str_m_moonshine_still_3
    moonshine_reach node=m_moonshine_mine_door near=300
    afterword_send peds=moonshine_guards_3 at=hero
    moonshine_reach node=m_moonshine_still_3 near=560
    EndMusicTrack
    fadetoblack on time=0.3 alpha=1
    wait 0.4 seconds
    moonshine_gone peds=moonshine_guards_3
    MapArrowHide
    moonshine_powder
    moonshine_double node=m_moonshine_walk_from
    hero:Teleport node=m_moonshine_run_from
    fadetoblack off time=0.3
    BlockWithSimpleCutscene {
        start
        end
        lockto=world
        Controlscript=moonshine_fuse_camera
        params={ }
        NoPlayHold
        frames=1200
    }
    killspawnedscript name=moonshine_burn
    moonshine_no_spark
    moonshine_no_double
    hero:Teleport node=m_moonshine_start_escape orient
    skatercam0:aimcamera_reset
    hero:unhide
    wait 2 gameframes
    fadetoblack off time=0.3 no_wait
endscript


script moonshine_powder
    Forced_create name=m_moonshine_tnt_1
    Forced_create name=m_moonshine_tnt_2
    Forced_create name=m_moonshine_tnt_3
    Forced_create name=m_moonshine_tnt_4
    Forced_create name=m_moonshine_tnt_5
endscript


script moonshine_fuse_camera
    moonshine_double:AI_GiveOrder name=Behavior_MoveToAndStopInDirection params={ waypoint=m_moonshine_walk_to movement_desc=default_walk_slow }
    // Behind Colton, towards the still.
    cinematiccamera_domorph lockto=world pos=(26640.0, -1385.0, -12960.0) quat=(-0.001193, 0.998796, -0.032246) fov=60 time=0 block
    cinematiccamera_domorph lockto=world pos=(26650.0, -1390.0, -13160.0) quat=(-0.001652, 0.998348, -0.040547) fov=55 time=4 block motion=smooth
    // The barrels, and the fuse on the ground.
    cinematiccamera_domorph lockto=world pos=(26700.0, -1405.0, -13470.0) quat=(-0.021010, 0.963256, -0.079114) fov=55 time=0 block
    cinematiccamera_domorph lockto=world pos=(26660.0, -1400.0, -13430.0) quat=(-0.092188, 0.904170, -0.249208) fov=50 time=2.5 block motion=smooth
    // A man with a torch, behind Colton's back.
    moonshine_torch_man
    m_moonshine_torch:AI_GiveOrder name=Behavior_MoveToAndStopInDirection params={ waypoint=m_moonshine_fuse_at movement_desc={ speed=10 arrival_distance=10 stop_distance=10 } }
    cinematiccamera_domorph lockto=world pos=(26530.0, -1435.0, -13370.0) quat=(-0.014407, -0.281767, 0.004231) fov=55 time=0 block
    wait 1.6 seconds
    m_moonshine_torch:AI_GiveOrder name=Behavior_CustomAnim params={ anim=RedHandGang_Kneel }
    wait 1.6 seconds
    spawnscriptlater moonshine_burn params={ from=0 frames=170 } id=moonshine_scripts
    m_moonshine_torch:AI_GiveOrder name=Behavior_CustomAnim params={ anim=M_EF_Ped_CalSoldier_Party_Laugh }
    m_moonshine_torch:agent_playvoicestream {
        stream_id=m_s_marcuslaugh
        control_id=moonshine_laugh
        volume=300
        dropoff=400
        dropoff_function=inv_exp
        priority=voice_priority_mission
        no_pitch_mod=true
        no_repeat_seconds=0
        animate_mouth=true
    }
    wait 2.5 seconds
    m_moonshine_torch:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=m_moonshine_run_to movement_desc={ movement=run_fast } }
    wait 0.8 seconds
    // The fuse burns towards the barrels.
    killspawnedscript name=moonshine_burn
    spawnscriptlater moonshine_burn params={ from=1 frames=90 } id=moonshine_scripts
    wait 2 gameframes
    cinematiccamera_domorph lockto=world pos=(26655.0, -1425.0, -13350.0) quat=(-0.015880, 0.982643, -0.100674) fov=55 time=0 block
    wait 1.6 seconds
    fadetoblack on time=0.2 alpha=1
    wait 0.3 seconds
endscript


script moonshine_torch_man
    if not IsAlive name=m_moonshine_torch
        Forced_create name=m_moonshine_torch
        wait 1 gameframe
        m_moonshine_torch:inventory_init { inventory=inventory_torch_Only_Nodrop }
        m_moonshine_torch:inventory_selectiteminslot { item_slot_id=torch }
        m_moonshine_torch:inventory_equipitem { equip_slot_id=right_hand }
    endif
    m_moonshine_torch:aiinfo_setinvincible
    m_moonshine_torch:agent_initfactions faction_set=faction_generic_friend
endscript


// The fuse of geometry.obj.
moonshine_fuse_way = [
    (26590.0, -1478.0, -13290.0) (26640.0, -1471.0, -13430.0) (26580.0, -1460.0, -13550.0) (26620.0, -1449.0, -13680.0)
]

// Sparks along the fuse, with the sound of a stick of dynamite, from a corner on.
script moonshine_burn
    moonshine_no_spark
    Forced_create name=m_moonshine_spark
    wait 1 gameframe
    <pos>=(moonshine_fuse_way [ <from> ])
    m_moonshine_spark:obj_setposition position=<pos>
    CreateDynamiteFuseParticleSystems DynamiteId=m_moonshine_spark DynamiteParams
    m_moonshine_spark:obj_playsound West_TNTIgnite vol=150 pitch=100 dropoff=500
    begin
        if (<from> > 2)
            break
        endif
        <a>=(moonshine_fuse_way [ <from> ])
        <from>=(<from> + 1)
        <b>=(moonshine_fuse_way [ <from> ])
        <step>=((1.0 / <frames>) * (<b> - <a>))
        <pos>=<a>
        begin
            <pos>=(<pos> + <step>)
            m_moonshine_spark:obj_setposition position=<pos>
            wait 1 gameframe
        repeat <frames>
    repeat
endscript


script moonshine_no_spark
    if CompositeObjectExists m_moonshine_spark
        DestroyDynamiteFuseParticleSystems DynamiteId=m_moonshine_spark
        m_moonshine_spark:obj_stopsound
        kill name=m_moonshine_spark
    endif
endscript


// Out before the time is up, with the powder going off behind him.
script moonshine_escape
    killspawnedscript id=moonshine_scripts
    moonshine_powder
    // He runs for it too.
    moonshine_torch_man
    m_moonshine_torch:aiinfo_setinvincible off
    m_moonshine_torch:agent_initfactions faction_set=faction_generic_enemy
    m_moonshine_torch:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=m_moonshine_run_to movement_desc={ movement=run_fast } }
    spawnscriptlater moonshine_burn params={ from=1 frames=700 } id=moonshine_scripts
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    SetMapArrowTarget node=m_moonshine_mine_door
    MapArrowShow
    cm_objective text=str_m_moonshine_escape_goal
    spawnscriptlater pex_timer params={ time=moonshine_fuse_time fail_message=str_m_moonshine_buried title=str_m_moonshine_time } id=moonshine_scripts
    spawnscriptlater moonshine_collapse id=moonshine_scripts
    moonshine_reach node=m_moonshine_mine_door near=420
    killspawnedscript id=moonshine_scripts
    hide_mission_meter
    MapArrowHide
    fadetoblack on time=0.2 alpha=1
    wait 0.3 seconds
    hero:Teleport node=m_moonshine_hero_away orient
    hero:hide
    moonshine_no_spark
    if IsAlive name=m_moonshine_torch
        kill name=m_moonshine_torch
    endif
    wait 1.5 seconds
    moonshine_boss_scene
endscript


moonshine_blasts = [
    m_moonshine_blast_1 m_moonshine_blast_2 m_moonshine_blast_3 m_moonshine_blast_4
    m_moonshine_blast_5 m_moonshine_blast_6
]

// One blast after another towards the entrance. None of them is close to Colton, unless
// he stands still.
script moonshine_collapse
    <index>=0
    begin
        wait 3.5 seconds
        GetNode (moonshine_blasts [ <index> ])
        moonshine_blast pos=(<node>.pos)
        <index>=(<index> + 1)
    repeat 6
endscript


script moonshine_blast
    CreateExplosion pos=<pos> damage=80 detonation_delay=0 full_damage_radius=100 reduced_damage_radius=220
endscript


// Irish leaves with a man on a horse, two others wait for the lawman, and the mine
// takes them.
script moonshine_boss_scene
    // Colton's horse may stand right here.
    if CompositeObjectExists herohorse
        herohorse:Teleport node=m_moonshine_horse_away
    endif
    Forced_create name=m_moonshine_boss
    Forced_create name=m_moonshine_boss_horse
    moonshine_mounted name=m_moonshine_rider horse=m_moonshine_rider_horse to=m_moonshine_rider_at
    // He is in the saddle in the last shot.
    moonshine_mounted name=m_moonshine_boss_up horse=m_moonshine_boss_up_horse to=m_moonshine_boss_waits
    Forced_create name=m_moonshine_side_1
    Forced_create name=m_moonshine_side_2
    wait 2 gameframes
    moonshine_calm peds=[ m_moonshine_boss m_moonshine_side_1 m_moonshine_side_2 ]
    m_moonshine_boss:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
    wait 0.3 seconds
    fadetoblack off time=0.2
    afterword_say start with=m_moonshine_boss who=m_moonshine_boss moonshine_shot_boss text=str_m_moonshine_say_8 words=8
    spawnscriptlater moonshine_ride_off params={ horse=m_moonshine_rider_horse from=m_moonshine_rider_at } id=moonshine_scripts
    BlockWithSimpleCutscene targetid=m_moonshine_boss moonshine_shot_boss frames=120 dont_wait_for_stream donthideplayer
    m_moonshine_side_1:AI_GiveOrder name=Behavior_MoveToAndStopInDirection params={ waypoint=m_moonshine_side_to_1 movement_desc={ movement=run_fast } }
    m_moonshine_side_2:AI_GiveOrder name=Behavior_MoveToAndStopInDirection params={ waypoint=m_moonshine_side_to_2 movement_desc={ movement=run_fast } }
    kill name=m_moonshine_boss
    kill name=m_moonshine_boss_horse
    m_moonshine_boss_up_horse:Teleport node=m_moonshine_boss_at orient
    afterword_say with=m_moonshine_boss_up who=m_moonshine_boss_up moonshine_shot_mouth text=str_m_moonshine_say_9 words=10
    spawnscriptlater moonshine_ride_off params={ horse=m_moonshine_boss_up_horse from=m_moonshine_boss_at } id=moonshine_scripts
    hero:hide
    BlockWithSimpleCutscene {
        end
        lockto=world
        Controlscript=moonshine_dive_camera
        params={ }
        NoPlayHold
        frames=1200
    }
    moonshine_no_double
    moonshine_gone peds=[ m_moonshine_boss_up m_moonshine_boss_up_horse m_moonshine_rider m_moonshine_rider_horse ]
    hero:Teleport node=m_moonshine_outside orient
    if CompositeObjectExists herohorse
        herohorse:Teleport node=m_moonshine_horse_ready orient
    endif
    skatercam0:aimcamera_reset
    hero:unhide
    wait 2 gameframes
    fadetoblack off time=0.3 no_wait
endscript


script moonshine_dive_camera
    cinematiccamera_domorph lockto=world pos=(27680.0, -1262.0, -11650.0) quat=(-0.034312, -0.614829, 0.026790) fov=60 time=0 block
    cinematiccamera_domorph lockto=world pos=(27680.0, -1252.0, -11650.0) quat=(-0.042382, -0.658555, 0.037194) fov=60 time=2.5 block motion=smooth
    moonshine_double node=m_moonshine_run_from
    moonshine_double:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=m_moonshine_run_to movement_desc={ movement=run_fast } }
    spawnscriptlater moonshine_chase id=moonshine_scripts
    // In the mine, ahead of him.
    cinematiccamera_domorph lockto=world pos=(26900.0, -1290.0, -11860.0) quat=(-0.062261, 0.891945, -0.129542) fov=65 time=0 block
    wait 0.5 seconds
    cinematiccamera_domorph lockto=world pos=(27080.0, -1225.0, -11740.0) quat=(-0.061817, 0.889976, -0.126875) fov=65 time=1 block motion=smooth
    // From outside.
    cinematiccamera_domorph lockto=world pos=(27460.0, -1255.0, -11520.0) quat=(0.028637, 0.876143, 0.052454) fov=60 time=0 block
    begin
        GetDistance objecta=moonshine_double posb=(27215.0, -1240.0, -11660.0)
        if (<dist_atob> < 45)
            break
        endif
        wait 1 gameframe
    repeat 240
    killspawnedscript name=moonshine_chase
    moonshine_double:AI_GiveOrder name=Behavior_CustomAnim params={ anim=M_SS_Ped_Denton_Dive }
    moonshine_blast pos=(26980.0, -1290.0, -11810.0)
    wait 0.45 seconds
    moonshine_blast pos=(27110.0, -1205.0, -11745.0)
    moonshine_blast pos=(27155.0, -1215.0, -11680.0)
    GetNode m_moonshine_mine_door
    CreateMolotovExplosion pos=(<node>.pos) cell_id=(<node>.cell_id) fireLifetime=8
    // The mine takes them.
    m_moonshine_side_1:aiinfo_setinvincible off
    m_moonshine_side_2:aiinfo_setinvincible off
    CreateExplosion pos=(27215.0, -1230.0, -11575.0) damage=1000 detonation_delay=0 full_damage_radius=60 reduced_damage_radius=90
    CreateExplosion pos=(27280.0, -1230.0, -11765.0) damage=1000 detonation_delay=0 full_damage_radius=60 reduced_damage_radius=90
    AI_KillArray names=[ m_moonshine_side_1 m_moonshine_side_2 ]
    wait 2.2 seconds
    fadetoblack on time=0.2 alpha=1
    wait 0.3 seconds
endscript


// The powder goes off right behind Colton's double, wherever he has just been. For show:
// it hurts nobody.
script moonshine_chase
    GetNode m_moonshine_run_from
    <behind>=(<node>.pos)
    begin
        if not CompositeObjectExists moonshine_double
            break
        endif
        moonshine_double:obj_getposition
        <now>=<pos>
        wait 0.35 seconds
        CreateExplosion pos=(<behind> + (0.0, 25.0, 0.0)) damage=0 detonation_delay=0 full_damage_radius=1 reduced_damage_radius=2
        <behind>=<now>
    repeat
endscript


// --- People

// Along the road, which is straight and flat for a while.
script moonshine_ride_off
    GetNode <from>
    <pos>=(<node>.pos)
    <horse>:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Horse_Gallop weight=1 } ] }
    begin
        <pos>=(<pos> + (7.4, -0.18, 3.05))
        <horse>:obj_setposition position=<pos>
        wait 1 gameframe
    repeat 85
endscript


// The navigation mesh hangs far above the road, and nobody gets into a saddle there. It is
// right at the mine's entrance, so they mount there and are brought over. They
// can't ride on their own there either: moonshine_ride_off does it for them.
script moonshine_mounted
    Forced_create name=<horse>
    Forced_create name=<name>
    wait 1 gameframe
    <horse>:Teleport node=m_moonshine_mount orient
    <name>:Teleport node=m_moonshine_mount orient
    <name>:aiinfo_setinvincible
    <name>:agent_initfactions faction_set=faction_generic_friend
    wait 2 gameframes
    <name>:AI_GiveOrder name=Behavior_InstantAcquireVehicle params={ vehicle=<horse> }
    wait 10 gameframes
    <horse>:Teleport node=<to> orient
    wait 2 gameframes
endscript


// Create everyone in peds who isn't there.
script moonshine_make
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


// They don't know yet.
script moonshine_calm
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


script moonshine_wake
    GetArraySize <peds>
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        if IsAlive name=<ped>
            <ped>:aiinfo_setinvincible off
            <ped>:agent_initfactions faction_set=faction_generic_enemy
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    afterword_send peds=<peds> at=hero
endscript


script moonshine_gone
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


// A line while the game goes on.
script moonshine_line time=5
    spawnscriptlater HUD_objective_dialog params={ character_name=<name> text=<text> Speaker=<who> wait_time=<time> }
endscript
