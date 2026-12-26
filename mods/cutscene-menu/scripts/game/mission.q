// Five cutscenes ship with the game, but nothing plays them. They run like
// custom missions, on the throwaway hero, and end back in the main menu.
//
// The game's own list has entries for three of them, but those carry on into
// the story afterwards, and TEST_A's names the wrong zone. The zones here come
// from where each cutscene's camera is. Two were animated around the world's
// origin, with no set: z_dodge is far away from there and leaves only sky.
missionlinks = #merge {
    // An earlier version of JS_Hollister, with the same opening shot.
    UNUSED_JS_IGC_CUT = {
        text = "UNUSED: JS IGC"
        name = "cutscenes\JS_IGC.cut"
        level = Level_WWW
        ped = 20
        next = m_mainmenu
        zone = "z_steamboat"
        type = cut
        custom_mission
        exitscript = unused_cutscene_done
        tod = tod_manager_default_afternoon
        sky = "default_sky"
    }
    // The early Colton, called Seth.
    UNUSED_HOODOO_INTRO_CUT = {
        text = "UNUSED: Hoodoo Intro"
        name = "cutscenes\Hoodoo_Intro.cut"
        level = Level_WWW
        ped = 20
        next = m_mainmenu
        zone = "z_dodge"
        type = cut
        custom_mission
        exitscript = unused_cutscene_done
        tod = tod_manager_default_afternoon
        sky = "default_sky"
    }
    // Colton and Soapy's ride, with grey stand-ins. It has no sound of its
    // own; see unused_cutscene_soapy_voices.
    UNUSED_SS_OUTRO_CUT = {
        text = "UNUSED: SS Outro"
        name = "cutscenes\SS_Outro.cut"
        level = Level_WWW
        ped = 20
        next = m_mainmenu
        zone = "z_dodge"
        type = cut
        custom_mission
        exitscript = unused_cutscene_done
        tod = tod_manager_default_afternoon
        sky = "default_sky"
    }
    UNUSED_TEST_A_CUT = {
        text = "UNUSED: TEST_A"
        name = "cutscenes\TEST_A.cut"
        level = Level_WWW
        ped = 20
        next = m_mainmenu
        zone = "z_LVWest"
        type = cut
        custom_mission
        exitscript = unused_cutscene_done
        tod = tod_manager_default_afternoon
        sky = "default_sky"
    }
    UNUSED_TEST_B_CUT = {
        text = "UNUSED: TEST_B"
        name = "cutscenes\TEST_B.cut"
        level = Level_WWW
        ped = 20
        next = m_mainmenu
        zone = "z_LVWest"
        type = cut
        custom_mission
        exitscript = unused_cutscene_done
        tod = tod_manager_default_afternoon
        sky = "default_sky"
    }
}

// The game runs this when one of them ends or is skipped, then loads
// m_mainmenu, which is only an empty world. Open the menu itself once it's
// there. This mustn't block or stop that change: the game freezes.
script unused_cutscene_done
    killspawnedscript name=unused_cutscene_soapy_voices
    StopaudioStreams
    spawnscriptlater noqbid unused_cutscene_to_menu
endscript


script unused_cutscene_to_menu
    begin
        wait 1 gameframe
        GetMissionName
        if ((<mission>=m_mainmenu) && (is_changing_missions=0))
            break
        endif
    repeat
    create_main_menu
endscript


// Colton and Soapy's conversation was recorded, and is heard in the finished
// game while riding in the next mission (m_ef). next is the time until the
// following line. The subtitles in ss_outro_text.q have the same timing.
unused_cutscene_soapy_lines = [
    { line=EF_SOAPY_RIDE_01 next=3.55 }
    { line=EF_COLTON_RIDE_01 next=4.65 }
    { line=EF_SOAPY_RIDE_02 next=3.65 }
    { line=EF_COLTON_RIDE_02 next=2.15 }
    { line=EF_SOAPY_RIDE_03 next=2.95 }
    { line=EF_COLTON_RIDE_03 next=2.05 }
    { line=EF_SOAPY_RIDE_04 next=5.05 }
    { line=EF_COLTON_RIDE_04 next=2.55 }
    { line=EF_SOAPY_RIDE_05 next=3.15 }
    { line=EF_COLTON_RIDE_05 next=2.0 }
]

// Started by the cutscene's first frame.
script unused_cutscene_soapy_voices
    // Cutscenes mute everything but their own soundtrack.
    SetSfxVolume PreviousSfxLevel
    wait 1.0 seconds
    GetArraySize unused_cutscene_soapy_lines
    <index>=0
    begin
        <entry>=(unused_cutscene_soapy_lines [ <index> ])
        PlayStream (<entry>.line) vol=300 priority=StreamPriority_VoiceMission no_pitch_mod=1
        wait (<entry>.next) seconds
        <index>=(<index> + 1)
    repeat <array_size>
endscript


custom_missions_list = #append [
    { id=unused_cut_js_igc text="CUT: HOLLISTER" pad_choose_script=custom_mission_choose pad_choose_params={ mission_pak=UNUSED_JS_IGC_CUT } hilite_scale=2.0 }
    { id=unused_cut_hoodoo_intro text="CUT: SETH" pad_choose_script=custom_mission_choose pad_choose_params={ mission_pak=UNUSED_HOODOO_INTRO_CUT } hilite_scale=1.3 }
    { id=unused_cut_ss_outro text="CUT: SOAPY" pad_choose_script=custom_mission_choose pad_choose_params={ mission_pak=UNUSED_SS_OUTRO_CUT } hilite_scale=1.4 }
    { id=unused_cut_test_a text="CUT: TEST A" pad_choose_script=custom_mission_choose pad_choose_params={ mission_pak=UNUSED_TEST_A_CUT } hilite_scale=1.5 }
    { id=unused_cut_test_b text="CUT: TEST B" pad_choose_script=custom_mission_choose pad_choose_params={ mission_pak=UNUSED_TEST_B_CUT } hilite_scale=1.5 }
]
