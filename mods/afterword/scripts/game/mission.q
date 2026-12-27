// 1: only once the game is 100% complete. 0: from the start of free roam.
afterword_needs_100 = 1

// What's done is kept in the game's own saved flags. It uses numbers up to 123
// and there are 256, so 200 and up are for this mod. Don't renumber them: saves
// have them. A new heroinfo tag won't do instead: reading one that a save
// doesn't have crashes the game.
AFTERWORD_HUNTER_DONE = 200
AFTERWORD_HUNTER_MET = 201
AFTERWORD_TRAIN_DONE = 202
AFTERWORD_TRAIN_MET = 203

// Missions that strangers send you on. They are side missions: Colton keeps his
// own things, and gets back to where he was. on_complete is for cm_complete.
missionlinks = #merge {
    // The buffalo-hunt mod's mission.
    afterword_hunter = {
        text = "THE HUNTER"
        name = "m_s_hb"
        level = Level_WWW
        ped = 20
        next = m_s_master
        start_zone = "Z_badlands"
        type = side
        stranger
        on_complete = afterword_complete
        done = AFTERWORD_HUNTER_DONE
        award_text = "THE STRANGER PAYS UP"
        award = [ { stat=Cash increment=5 } ]
    }
}

// The game's own script, which runs whenever free roam starts, plus the
// strangers. The scripts they need are in m_s_master_scripts.q.
script mastersidemissioninit
    begin
        if (SideMissionAwarding=0)
            break
        endif
        wait 1 gameframe
    repeat
    begin
        if (IsMissionTextLoaded mission=m_s_master)
            break
        endif
        wait 1 gameframe
    repeat
    FormatText checksumname=mission_checksum "%s" s=<mission>
    if not StructureContains structure=(missionlinks.<mission_checksum>) zones
        ScriptAssert "No links found in Mission %s (intro mission), add Zones = [ M_S_Master ]?" s=<mission>
    endif
    mastersidemission=((missionlinks.<mission_checksum>.zones) [ 0 ])
    FormatText checksumname=monitor_checksum textname=mytext "%s_Zone_Monitor" s=(missionlinks.<mastersidemission>.name)
    spawnscriptlater <monitor_checksum>
    spawnscriptlater afterword_hunter_watch
    spawnscriptlater afterword_train_watch
endscript


// Is there still a stranger to meet?
script afterword_open
    if getGlobalFlag flag=<done>
        return false
    endif
    if (afterword_needs_100=1)
        if not getGlobalFlag flag=ALL_GAME_COMPLETED
            return false
        endif
        // The flag stays when the story is played again. m_jh_intro is the free
        // roam after the story.
        hero:heroinfo_getmainmission
        if not (<main_mission>=m_jh_intro)
            return false
        endif
    endif
    return true
endscript


// Spawned with noqbid: it outlives the pak the strangers are in.
script afterword_enter
    DisableRestartNodes
    fadetoblack on time=0.4 alpha=1.0
    wait 0.6 seconds
    hero:inventory_save_mission
    hero:inventory_save_checkpoint
    Mission_Load_Fadeout
    SideMission side_mission=<mission> restart_stage=<stage> asyncload=0
endscript


// Spawned with noqbid by cm_complete when a stranger's mission is won. He pays
// once: a mission played again from the pause menu is only for fun.
script afterword_complete
    GetMissionName
    <link>=(missionlinks.<mission>)
    SetGlobalFlag flag=STATE_MISSION_COMPLETE
    <done>=(<link>.done)
    <paid>=0
    if getGlobalFlag flag=<done>
        <paid>=1
    endif
    SetGlobalFlag flag=<done>
    kill_start_key_binding
    pausegame
    root_window:settags awards_finished=false
    if (<paid>=1)
        HUD_mission_success brief="YOU COMPLETED THE MISSION"
    else
        <award>=(<link>.award)
        AwardStats stats=<award>
        HUD_mission_success stats=<award> brief=(<link>.award_text)
    endif
    begin
        root_window:getsingletag awards_finished
        if (<awards_finished>=true)
            break
        endif
        wait 5 gameframes
    repeat
    restore_start_key_binding
    ExitSideMission
endscript
