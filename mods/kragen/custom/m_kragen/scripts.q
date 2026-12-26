// Kragen's Stronghold: up the mountain on foot, through the gate of the
// palisade, then Kragen himself, who throws dynamite from the old mill. Dying
// restarts the current stage. geometry.py makes the palisade.
m_kragen_checkpoints = {
    trail = {
        checkpoint
        text = str_m_kragen_trail
        restartnode = m_kragen_start_trail
        zone = "z_foothilln"
        run = kragen_trail
    }
    ledge = {
        checkpoint
        text = str_m_kragen_ledge
        restartnode = m_kragen_start_ledge
        zone = "z_foothilln"
        run = kragen_ledge
    }
    camp = {
        checkpoint
        text = str_m_kragen_camp
        restartnode = m_kragen_start_camp
        zone = "z_foothilln"
        run = kragen_camp
    }
    gate = {
        checkpoint
        text = str_m_kragen_gate
        restartnode = m_kragen_start_gate
        zone = "z_foothilln"
        run = kragen_gate
    }
    boss = {
        checkpoint
        text = str_m_kragen_boss
        restartnode = m_kragen_start_boss
        zone = "z_foothilln"
        run = kragen_boss
    }
}
kragen_trail_peds = [ m_kragen_trail_01 m_kragen_trail_02 m_kragen_trail_03 m_kragen_trail_04 ]
kragen_ledge_peds = [ m_kragen_ledge_01 m_kragen_ledge_02 m_kragen_ledge_03 m_kragen_ledge_04 m_kragen_ledge_05 ]
kragen_camp_peds = [ m_kragen_camp_01 m_kragen_camp_02 m_kragen_camp_03 m_kragen_camp_04 m_kragen_camp_05 m_kragen_camp_06 ]
kragen_guard_peds = [ m_kragen_boss_01 m_kragen_boss_02 m_kragen_boss_03 ]
kragen_joe_peds = [ m_kragen_joe ]

// The game's Ped_JoeKragen is on Colton's side: the finished game only uses
// him, renamed, as the marshal in Empire. Same man, now an enemy.
Ped_KragenBoss = {
    human_creation_params
    sex = male
    // Magruder's bundle of dynamite, from the last fight of the game.
    inventory = inventory_magruder_dynamite_nodrop_nomelee
    stats = {
        stats_boss
        health = { health=3000.0 crit_damage_percent_cap=200.0 }
    }
    faction = faction_generic_enemy
    Appearance_JoeKragen
    voice_profile = rancher
}

// Colton's double in the scene at the gate.
Ped_KragenColton = {
    human_creation_params
    sex = male
    ped_body = { desc_id=Ped_KragenColton }
    inventory = inventory_pistol
    faction = faction_generic_friend
    triggerscript = NullScript
}

kragen_pack_components = [
    { component=attach }
    { component=locator }
    { component=model }
]

script m_kragen_DEINIT
    custom_mission_deinit
    killspawnedscript name=kragen_throw_loop
    killspawnedscript name=kragen_watch_health
    killspawnedscript name=kragen_scene_walk
    kragen_scene_quiet
    hide_mission_meter
    kragen_drop_pack
    if CompositeObjectExists kragen_scene_colton
        kragen_scene_colton:die
    endif
    // The mill's own walls, which kragen_open_mill took away.
    Forced_create name=Z_FoothillN_jp_bustedmill_02_col
    EndMusicTrack
endscript


script kragen_trail
    cm_objective text=str_m_kragen_trail_goal
    cm_wave peds=kragen_trail_peds
endscript


script kragen_ledge
    cm_objective text=str_m_kragen_ledge_goal
    cm_wave peds=kragen_ledge_peds
endscript


script kragen_camp
    cm_objective text=str_m_kragen_camp_goal
    cm_wave peds=kragen_camp_peds
endscript


// The game's mill is one solid block. m_kragen_mill has the same outline, but
// is open where the end wall is broken.
script kragen_open_mill
    if IsCreated Z_FoothillN_jp_bustedmill_02_col
        kill name=Z_FoothillN_jp_bustedmill_02_col
    endif
endscript


script kragen_gate
    kragen_open_mill
    cm_objective text=str_m_kragen_gate_goal
    begin
        GetDistance objecta=hero posb=(12155.0, 757.0, -18170.0)
        if (<dist_atob> < 75)
            break
        endif
        wait 1 gameframe
    repeat
    kragen_scene
endscript


script kragen_boss
    kragen_open_mill
    if not IsAlive name=m_kragen_joe
        kragen_make_joe
    endif
    StartMusicTrack track="music\vag\songs\BOSS_Duchie" loop
    set_mission_meter_target target=m_kragen_joe name=str_m_kragen_boss
    show_mission_meter
    killspawnedscript name=kragen_throw_loop
    killspawnedscript name=kragen_watch_health
    spawnscriptlater kragen_throw_loop
    spawnscriptlater kragen_watch_health
    cm_objective text=str_m_kragen_boss_goal
    cm_wave peds=kragen_guard_peds
    if IsAlive name=m_kragen_joe
        killspawnedscript id=custom_mission_arrows
        spawnscriptlater SetMapArrowGroup params={ group=kragen_joe_peds } id=custom_mission_arrows
        BlockUntilDead deathlist=kragen_joe_peds
    endif
    cm_complete
endscript


// Kragen, in the hole in the mill's end wall with a lit bundle in his hand.
script kragen_make_joe
    Forced_create name=m_kragen_joe
    wait 1 gameframe
    m_kragen_joe:Teleport node=m_kragen_joe orient
    m_kragen_joe:AI_GiveOrder name=Behavior_AimAt params={ object=hero }
    kragen_hold_pack
endscript


// The lit bundle in his hand is only for show: kragen_throw makes the real one.
script kragen_hold_pack
    kragen_drop_pack
    CreateCompositeObjectInstance priority=COIM_Priority_Permanent heap=gameobj oldheap=com components=kragen_pack_components params={
        name=kragen_pack
        Item_Magruder_Dynamite
    }
    kragen_pack:locator_teleport object=m_kragen_joe
    kragen_pack:attach_attach to=m_kragen_joe (weaponattachlocations.throwing)
    CreateDynamiteFuseParticleSystems DynamiteId=kragen_pack DynamiteParams
endscript


script kragen_drop_pack
    if CompositeObjectExists kragen_pack
        DestroyDynamiteFuseParticleSystems DynamiteId=kragen_pack
        kragen_pack:die
    endif
endscript


script kragen_throw_loop
    wait 2 seconds
    begin
        if not IsAlive name=m_kragen_joe
            break
        endif
        m_kragen_joe:AI_GiveOrder name=Behavior_CustomAnim params={ anim=Gun_Dynamite_IdleThrow }
        wait 0.5 seconds
        if not IsAlive name=m_kragen_joe
            break
        endif
        kragen_drop_pack
        kragen_throw
        wait 0.7 seconds
        if not IsAlive name=m_kragen_joe
            break
        endif
        m_kragen_joe:AI_GiveOrder name=Behavior_AimAt params={ object=hero }
        kragen_hold_pack
        wait randomrange (2.0, 3.2) seconds
    repeat
endscript


// create_dynamite_item_object, but thrown low, to come out under the roof.
script kragen_throw
    hero:obj_getposition
    <target_pos>=(<pos> + randomrange (-60.0, 60.0) * (0.0, 0.0, 1.0) + randomrange (-60.0, 60.0) * (1.0, 0.0, 0.0))
    <shot_from_pos>=(12990.0, 968.0, -17960.0)
    GetUniqueCompositeObjectID preferredid=magruder_dynamite
    <item_obj_id>=<uniqueid>
    if CreateCompositeObjectInstance {
        priority=COIM_Priority_GameObject
        heap=projectile
        oldheap=generic
        components=dynamite_item_object_components
        params={
            name=<item_obj_id>
            pos=<shot_from_pos>
            (itemrigidbodyparams.dynamite_rigid_body_params)
            Item_Magruder_Dynamite
            source_obj_id=m_kragen_joe
            shot_from_pos=<shot_from_pos>
            source_item_id=magruder_dynamite_throw
        }
        }
        m_kragen_joe:playvoiceoverbyevent event_id=throwdynamite
        CreateDynamiteFuseParticleSystems DynamiteId=<item_obj_id> DynamiteParams
        <item_obj_id>:locator_teleport object=m_kragen_joe
        <item_obj_id>:obj_setposition position=<shot_from_pos>
        <item_obj_id>:obj_switchscript Dynamite_Beacon params={ attacker=m_kragen_joe }
        <item_obj_id>:rigidbody_enable
        <item_obj_id>:rigidbody_enableplayercollision
        <item_obj_id>:rigidbody_enableterraincollision
        <item_obj_id>:rigidbody_solveshootvel target_pos=<target_pos> target_vel=(0.0, 0.0, 0.0) speed=720 shoot_high=false
        <item_obj_id>:rigidbody_setvelocities vel=<vel> rotvel=(randomrange (-10.1, 10.1) * (0.0, 0.0, 1.0))
        <item_obj_id>:WWW_SFX_TNT_Ignite
        <item_obj_id>:settags hit_item_type=hit_dynamite
    endif
endscript


script kragen_watch_health
    BlockUntilDead deathlist=kragen_joe_peds
    hide_mission_meter
    killspawnedscript name=kragen_throw_loop
    kragen_drop_pack
endscript


// Colton walks in with his pistol out; Kragen in the mill; back to Colton.
// The Colton who walks is a double: the real one waits hidden behind the
// camera and takes over for the last shot, which ends on the player's camera.
script kragen_scene
    kragen_make_joe
    createped ped=kragen_scene_colton profile=Ped_KragenColton
    BlockWithSimpleCutscene {
        start
        end
        lockto=world
        Controlscript=kragen_scene_camera
        params={ }
        NoPlayHold
        frames=1200
    }
    kragen_scene_quiet
    killspawnedscript name=kragen_scene_walk
    if CompositeObjectExists kragen_scene_colton
        kragen_scene_colton:die
    endif
    hero:Teleport node=m_kragen_scene_to orient
    skatercam0:aimcamera_reset
    hero:unhide
endscript


script kragen_scene_walk
    kragen_scene_colton:Teleport node=m_kragen_scene_from orient
    kragen_scene_colton:Item_GiveAndEquip pistol
    kragen_scene_colton:AI_GiveOrder name=Behavior_EquippedMoveToAndStopInDirection params={ waypoint=m_kragen_scene_to movement_desc=default_walk_slow }
    // Stop inside and look around
    begin
        GetDistance objecta=kragen_scene_colton posb=(12235.0, 757.0, -18170.0)
        if (<dist_atob> < 45)
            break
        endif
        wait 1 gameframe
    repeat
    kragen_scene_colton:AI_GiveOrder name=Behavior_CustomAnim params={ anim=Gun_StandIdle_LookAround }
endscript


// "Let's see how fast you are!", recorded for another Kragen, Matt, and never
// used in the finished game.
script kragen_scene_speak
    wait 1 seconds
    m_kragen_joe:agent_playvoicestream {
        stream_id=M_BO_MattKragen04
        control_id=kragen_scene_line
        volume=700
        dropoff=150
        dropoff_function=exponential
        priority=voice_priority_mission
        no_pitch_mod=true
        no_repeat_seconds=0
        animate_mouth=true
    }
    if (cutscene_subtitles=on)
        SetScreenElementLock id=root_window off
        CreateScreenElement {
            type=textblockelement
            parent=root_window
            id=kragen_scene_text
            font=small
            text=str_m_kragen_scene
            pos=(320.0, 400.0)
            dims=(500.0, 0.0)
            just=[ center top ]
            scale=1.2
            rgba=[ 108 108 80 128 ]
            allow_expansion
            shadow
            shadow_rgba=[ 0 0 0 128 ]
            shadow_offs=(2.0, 2.0)
            z_priority=160
        }
        wait 2.7 seconds
        DestroyScreenElement id=kragen_scene_text
    endif
endscript


script kragen_scene_quiet
    killspawnedscript name=kragen_scene_speak
    StopStream kragen_scene_line
    if ScreenElementExists id=kragen_scene_text
        DestroyScreenElement id=kragen_scene_text
    endif
endscript


script kragen_scene_camera
    hero:Teleport node=m_kragen_scene_wait orient
    spawnscriptlater kragen_scene_walk
    // Ahead of him, through the gate.
    cinematiccamera_domorph lockto=world pos=(12290.0, 815.0, -18120.0) lookatpos=(12100.0, 815.0, -18170.0) fov=60 time=0 block
    cinematiccamera_domorph lockto=world pos=(12340.0, 822.0, -18130.0) lookatpos=(12160.0, 812.0, -18170.0) fov=55 time=7 block motion=smooth
    // Kragen
    spawnscriptlater kragen_scene_speak
    cinematiccamera_domorph lockto=world pos=(12640.0, 930.0, -18010.0) lookatpos=(13020.0, 960.0, -17960.0) fov=50 time=0 block
    cinematiccamera_domorph lockto=world pos=(12925.0, 992.0, -17945.0) lookatpos=(13022.0, 962.0, -17960.0) fov=45 time=2.5 block motion=smooth
    wait 1.5 seconds
    // The real Colton takes over
    killspawnedscript name=kragen_scene_walk
    if CompositeObjectExists kragen_scene_colton
        kragen_scene_colton:die
    endif
    hero:Teleport node=m_kragen_scene_to orient
    hero:unhide
    skatercam0:unpause
    skatercam0:aimcamera_reset
    wait 5 gameframes
    skatercam0:obj_getposition
    skatercam0:obj_getquat
    cinematiccamera_domorph lockto=world pos=<pos> quat=<quat> using_camera_coordinates fov=72 time=2.5 block motion=smooth
endscript
