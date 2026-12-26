// Hollister's Dynamite Run, after his last stand in Battle at the Steamboat, but
// in the town square of Empire.
// He runs at Colton with dynamite strapped to him and goes off when he dies or
// gets close. Only the kills count. Dying starts the five minutes again.
m_hollister_checkpoints = {
    run = {
        checkpoint
        text = str_m_hollister_run
        restartnode = m_hollister_start
        zone = "z_LVWest"
        run = hollister_run
    }
}
hollister_time_limit = 300
hollister_seconds = 0
hollister_kills = 0
hollister_blast_distance = 110
hollister_peds = [ m_hollister_01 m_hollister_02 m_hollister_03 m_hollister_04 m_hollister_05 ]
hollister_lines = [
    JS_hef_hol01
    JS_hef_hol03
    JS_hf_hol_battle_talk03
    JS_hf_hol_battle_talk07
    JS_hf_hol_battle_talk14
    JS_hf_hol_battle_talk15
    JS_hf_hol_battle_talk17
    JS_hf_hol_battle_talk19
    JS_hf_hol_battle_talk20
    JS_hf_hol_battle_talk21
]

// The game's Ped_Hollister has a rifle and 6000 health.
Ped_HollisterRunner = {
    human_creation_params
    sex = male
    inventory = inventory_fist
    stats = {
        stats_boss
        health = { health=300.0 crit_damage_percent_cap=200.0 }
    }
    faction = faction_generic_enemy
    anim_profile = Hollister_anim_profile
    Appearance_Hollister
    voice_profile = Hollister
}
hollister_movement = {
    ped_urgent_point_move
    id = hollister_movement
}

// Bundles of dynamite on his belly, his chest and his back. From the chest bone,
// x is his left, y is backwards and z is up. The first one has the lit fuse.
hollister_packs = [
    {
        name = hollister_pack_1
        attach_bone = Bone_Chest
        attach_angles = (0.0, 0.0, 1.57)
        attach_offset = (0.0, -9.0, -12.0)
    }
    {
        name = hollister_pack_2
        attach_bone = Bone_Chest
        attach_angles = (1.57, 0.0, 0.0)
        attach_offset = (4.5, -7.5, -1.5)
    }
    {
        name = hollister_pack_3
        attach_bone = Bone_Chest
        attach_angles = (1.57, 0.0, 0.0)
        attach_offset = (-4.5, -7.5, -1.5)
    }
    {
        name = hollister_pack_4
        attach_bone = Bone_Chest
        attach_angles = (0.0, 0.0, 1.57)
        attach_offset = (0.0, 10.0, -4.0)
    }
]
hollister_pack_components = [
    { component=attach }
    { component=locator }
    { component=model }
]

script m_hollister_DEINIT
    custom_mission_deinit
    hollister_clean_up
    EndMusicTrack
endscript


script hollister_clean_up
    killspawnedscript name=hollister_clock
    hollister_unstrap
    if ScreenElementExists id=hollister_hud
        DestroyScreenElement id=hollister_hud
    endif
endscript


script hollister_run
    hollister_clean_up
    change hollister_seconds=(hollister_time_limit)
    change hollister_kills=0
    hollister_make_hud
    StartMusicTrack track="music\vag\songs\BOSS_Hollister" loop
    cm_objective text=str_m_hollister_goal
    wait 2 seconds
    spawnscriptlater hollister_clock
    <index>=0
    begin
        if (hollister_seconds < 1)
            break
        endif
        <ped>=(hollister_peds [ <index> ])
        hollister_attack ped=<ped>
        wait 1 seconds
        // Any starting point but the last one
        <index>=(<index> + random( @ 1 @ 2 @ 3 @ 4))
        if (<index> > 4)
            <index>=(<index> - 5)
        endif
    repeat
    killspawnedscript name=hollister_clock
    FormatText textname=result "TIME'S UP! HOLLISTER DIED %d TIMES" d=(hollister_kills)
    if (hollister_kills=1)
        <result>="TIME'S UP! HOLLISTER DIED ONCE"
    endif
    cm_objective text=<result> time=6
    PlayStream JS_hef_hero03 vol=200 priority=StreamPriority_VoiceMission
    wait 6 seconds
    cm_complete
endscript


// One run, until he's dead, too close or out of time.
script hollister_attack
    Forced_create name=<ped>
    wait 1 gameframe
    <ped>:aiinfo_disablecanincapacitate
    hollister_strap ped=<ped>
    <ped>:AI_GiveOrder name=Behavior_Follow params={ object=hero movement_desc=hollister_movement }
    <line>=(hollister_lines [ (random( @ 0 @ 1 @ 2 @ 3 @ 4 @ 5 @ 6 @ 7 @ 8 @ 9)) ])
    <ped>:agent_playvoicestream {
        stream_id=<line>
        control_id=hollister_line
        volume=400
        dropoff=400
        dropoff_function=exponential
        priority=voice_priority_mission
        no_pitch_mod=true
        no_repeat_seconds=0
        animate_mouth=true
    }
    <killed>=0
    begin
        if not IsAlive name=<ped>
            <killed>=1
            break
        endif
        // Out of health but still alive: lying wounded
        <ped>:aiinfo_gethealth
        if (<health> < 1)
            <killed>=1
            break
        endif
        <ped>:obj_getposition
        <blast_pos>=<pos>
        hero:obj_getposition
        GetDistance posa=<blast_pos> posb=<pos>
        if (<dist_atob> < hollister_blast_distance)
            break
        endif
        if (hollister_seconds < 1)
            break
        endif
        wait 1 gameframe
    repeat
    StopStream hollister_line
    hollister_unstrap
    if (<killed>=1)
        change hollister_kills=(hollister_kills + 1)
        hollister_show_kills
        hollister_supplies
    else
        if (hollister_seconds > 0)
            cm_objective text=str_m_hollister_close time=2
        endif
    endif
    <blast_pos>=(<blast_pos> + (0.0, 40.0, 0.0))
    CreateExplosion pos=<blast_pos>
    CreateCannonExplosionParticleSystems pos=<blast_pos>
    wait 2 gameframes
    if IsAlive name=<ped>
        kill name=<ped>
    endif
endscript


script hollister_strap
    GetArraySize hollister_packs
    <index>=0
    begin
        <pack>=(hollister_packs [ <index> ])
        <name>=(<pack>.name)
        CreateCompositeObjectInstance priority=COIM_Priority_Permanent heap=gameobj oldheap=com components=hollister_pack_components params={
            name=<name>
            Item_Magruder_Dynamite
        }
        <name>:locator_teleport object=<ped>
        <name>:attach_attach to=<ped> attach_bone=(<pack>.attach_bone) attach_angles=(<pack>.attach_angles) attach_offset=(<pack>.attach_offset)
        <index>=(<index> + 1)
    repeat <array_size>
    CreateDynamiteFuseParticleSystems DynamiteId=hollister_pack_1 DynamiteParams
endscript


script hollister_unstrap
    if CompositeObjectExists hollister_pack_1
        DestroyDynamiteFuseParticleSystems DynamiteId=hollister_pack_1
    endif
    GetArraySize hollister_packs
    <index>=0
    begin
        <pack>=(hollister_packs [ <index> ])
        <name>=(<pack>.name)
        if CompositeObjectExists <name>
            <name>:die
        endif
        <index>=(<index> + 1)
    repeat <array_size>
endscript


// Ammunition for every kill, whiskey for every fifth.
script hollister_supplies
    GetArraySize CarriedWeaponTypeList
    <index>=0
    begin
        hero:AddAmmo WeaponType=(CarriedWeaponTypeList [ <index> ]) amount=10
        <index>=(<index> + 1)
    repeat <array_size>
    <left>=(hollister_kills)
    begin
        if (<left> < 5)
            break
        endif
        <left>=(<left> - 5)
    repeat
    if (<left>=0)
        hero:canteen_fill
        cm_objective text=str_m_hollister_flask time=2
    endif
endscript


script hollister_make_hud
    SetScreenElementLock id=player1_panel_container off
    CreateScreenElement {
        id=hollister_hud
        type=ContainerElement
        parent=player1_panel_container
        pos=(30.0, 110.0)
        just=[ left top ]
    }
    CreateScreenElement {
        id=hollister_hud_time
        type=textelement
        parent=hollister_hud
        pos=(0.0, 0.0)
        just=[ left top ]
        scale=(1.5, 1.7)
        rgba=(hud_color.mission_meter_text)
        font=small
        text=""
        shadow
        shadow_rgba=(hud_color.gun_barrel)
        shadow_offs=(1.0, 1.0)
    }
    CreateScreenElement {
        id=hollister_hud_kills
        type=textelement
        parent=hollister_hud
        pos=(0.0, 30.0)
        just=[ left top ]
        scale=(1.0, 1.15)
        rgba=(hud_color.mission_meter_text)
        font=small
        text=""
        shadow
        shadow_rgba=(hud_color.gun_barrel)
        shadow_offs=(1.0, 1.0)
    }
    hollister_show_time
    hollister_show_kills
endscript


script hollister_show_kills
    FormatText textname=text "KILLS: %d" d=(hollister_kills)
    SetScreenElementProps id=hollister_hud_kills text=<text>
endscript


script hollister_show_time
    <minutes>=0
    <seconds>=(hollister_seconds)
    begin
        if (<seconds> < 60)
            break
        endif
        <minutes>=(<minutes> + 1)
        <seconds>=(<seconds> - 60)
    repeat
    <zero>=""
    if (<seconds> < 10)
        <zero>="0"
    endif
    FormatText textname=text "%m:%z%s" m=<minutes> z=<zero> s=<seconds>
    SetScreenElementProps id=hollister_hud_time text=<text>
    if (hollister_seconds < 11)
        DoScreenElementMorph id=hollister_hud_time rgba=(player_health_hurt)
    endif
endscript


script hollister_clock
    begin
        wait 1 seconds
        change hollister_seconds=(hollister_seconds - 1)
        hollister_show_time
        if (hollister_seconds < 1)
            break
        endif
    repeat
endscript
