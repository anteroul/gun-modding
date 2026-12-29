// What custom missions run on. A mission's stages are a struct:
//
//   m_example_checkpoints = {
//       first = { checkpoint text=str_first restartnode=m_example_start zone="z_dodge" run=example_first }
//       ...
//   }
//
// Each stage calls its run script and ends when that returns; the next stage
// follows. The last one ends the mission with cm_complete.

// The entries under CUSTOM MISSIONS in the main menu, and under GUN >
// MISSIONS > CUSTOM in the pause options. The mod tool adds one for each
// mission under a mod's custom/ folder.
custom_missions_list = [ ]

// The tool generates <mission>_INIT and <mission>_DEINIT, which call these.
script custom_mission_init
    ClearAllMissionFlags
    CheckPointInit array=<stages> stage=<stage>
    spawnscriptlater custom_mission_run params={ stages=<stages> restart_stage=<restart_stage> } id=custom_mission_scripts
endscript


script custom_mission_deinit
    killspawnedscript id=custom_mission_scripts
    // It walks a list in the mission's pak, which is about to be unloaded.
    killspawnedscript id=custom_mission_arrows
endscript


script custom_mission_run
    checkpointstart <...>
    <state>=NOTHING
    COIM_PreAllocate peds=30
    begin
        GetCurrentCheckPointStageAndState <...>
        if (<state>=main)
            CASE_VERIFY_MAIN state=<state> stage=<stage>
            <this_stage>=(<stages>.<stage>)
            if StructureContains structure=<this_stage> run
                <run>=(<this_stage>.run)
                <run>
            endif
        else
            CheckPointDefaultState state=<state> stage=<stage>
        endif
    repeat
endscript


// Helpers for run scripts.

// Show a new objective.
script cm_objective time=4
    spawnscriptlater HUD_objective_next params={ next_obj_msg=<text> time=<time> }
endscript


// Create someone who fights alongside the hero and can't be killed.
script cm_ally
    if not IsAlive name=<name>
        Forced_create name=<name>
        wait 1 gameframe
        <name>:aiinfo_setinvincible
        <name>:AI_GiveOrder name=Style_Balanced
    endif
endscript


// Create everyone in peds, send them after the hero, and wait until all of
// them are dead. leader, if given, has leader_health.
script cm_wave leader_health=800
    GetArraySize <peds>
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        Forced_create name=<ped>
        <index>=(<index> + 1)
    repeat <array_size>
    wait 1 gameframe
    if GotParam leader
        <leader>:aiinfo_sethealth <leader_health>
    endif
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        if IsAlive name=<ped>
            <ped>:AI_GiveOrder name=Style_Aggressive params={ threats=[ { name=hero init_danger=200 min_danger=20 } ] }
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    killspawnedscript id=custom_mission_arrows
    spawnscriptlater SetMapArrowGroup params={ group=<peds> } id=custom_mission_arrows
    BlockUntilDead deathlist=<peds>
endscript


// The mission is won. Doesn't return. on_complete in the mission's link is a
// script to run instead of going back to the main menu.
script cm_complete
    // He took the last one with him: that's a lost mission, not a won one.
    if getGlobalFlag flag=STATE_HERO_DYING
        block
    endif
    GetMissionName
    if StructureContains structure=(missionlinks.<mission>) on_complete
        <on_complete>=(missionlinks.<mission>.on_complete)
        spawnscriptlater noqbid <on_complete>
    else
        spawnscriptlater noqbid custom_mission_complete
    endif
    block
endscript


// Spawned with noqbid: it outlives the mission's pak.
script custom_mission_complete
    SetGlobalFlag flag=STATE_MISSION_COMPLETE
    kill_start_key_binding
    pausegame
    root_window:settags awards_finished=false
    HUD_mission_success
    begin
        root_window:getsingletag awards_finished
        if (<awards_finished>=true)
            break
        endif
        wait 5 gameframes
    repeat
    fadetoblack on time=0 alpha=1
    create_main_menu
    fadetoblack off time=0
endscript
