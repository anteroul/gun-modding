// Adds CUSTOM to the leftover debug menu's mission list (pause, OPTIONS, GUN,
// MISSIONS). The GUN entry itself only shows with the debug-menu mod.

// The game's own script plus the CUSTOM line.
script create_debug_mission_menu
    debug_menu_struct=[
    { id=debug_missions text="MAIN" pad_choose_script=create_debug_mission_main_menu hilite_scale=1.2 }
    { id=debug_intro text="INTRO" pad_choose_script=create_debug_mission_intro_menu hilite_scale=1.2 }
    { id=debug_cutscene1 text="CUTSCENES 1" pad_choose_script=create_debug_mission_cutscene_menu_1 hilite_scale=2.0 }
    { id=debug_cutscene2 text="CUTSCENES 2" pad_choose_script=create_debug_mission_cutscene_menu_2 hilite_scale=2.0 }
    { id=debug_side text="SIDE" pad_choose_script=create_debug_mission_side_menu hilite_scale=0.01 }
    { id=debug_custom text="CUSTOM" pad_choose_script=create_debug_mission_custom_menu hilite_scale=1.2 }
    ]
    make_left_menu menu_struct=<debug_menu_struct> title="MISSIONS" pad_back_script=create_debug_menu helper_text_elements=<helper_text_elements>
endscript


// Same list on the right as MAIN, SIDE and the others. Those are filled by the
// engine's AddMissionsToMenu, which can't ask before leaving the current game.
script create_debug_mission_custom_menu
    GetArraySize custom_missions_list
    if (<array_size>=0)
        make_right_menu scrolling title="MISSIONS" debug=debug menu_struct=custom_missions_none
    else
        make_right_menu scrolling title="MISSIONS" debug=debug menu_struct=custom_missions_list
    endif
endscript


// Custom missions replace the hero with a throwaway one, so ask first, like
// QUIT GAME does.
script create_custom_mission_dialog
    FireEvent type=unfocus target=pause_right_menu
    DoScreenElementMorph id=pause_right_menu_anchor alpha=0 time=0.25
    DoScreenElementMorph {
    id=pause_menu_anchor
    alpha=0
    time=0.25
    }
    HUD_fancy_message {
    title="WARNING"
    dims=(640.0, 128.0)
    buttons
    brief="LEAVE YOUR CURRENT GAME?"
    descrip="All progress since your last save will be lost. To continue your game afterwards, load it from the main menu. Start anyway?"
    pad_back_script=custom_mission_dialog_no
    }
    create_fancy_message_menu_item { id=custom_dialog_yes
    text="YES"
    hilite_scale= -0.3
    pad_choose_script=custom_mission_dialog_yes
    pad_choose_params={ mission_pak=<mission_pak> }
    }
    create_fancy_message_menu_item { id=custom_dialog_no
    text="NO"
    hilite_scale= -0.6
    pad_choose_script=custom_mission_dialog_no
    pad_choose_params={ }
    default_focus
    }
    FireEvent type=focus target=fancy_message_dialog data={ child_id=custom_dialog_no }
    SetScreenElementLock id=fancy_message_anchor on
endscript


// pause_menu_quit_no, but back to the list on the right.
script custom_mission_dialog_no
    FireEvent type=unfocus target=fancy_message_dialog
    HUD_close_fancy_message
    DoScreenElementMorph id=pause_menu_anchor alpha=1 time=0.25
    DoScreenElementMorph id=pause_right_menu_anchor alpha=1 time=0.25
    SetAnalogStickActiveForMenus 1
    FireEvent type=focus target=pause_right_menu
endscript


script custom_mission_dialog_yes
    HUD_close_fancy_message
    spawnscriptlater noqbid custom_mission_launch_paused params={ mission_pak=<mission_pak> }
endscript


// Leave the running mission. debugchangemission, which the debug menu's other
// lists use, hangs here when a story mission is running: it swaps the hero's
// model (set_player_to_model_hack).
script custom_mission_launch_paused
    fadetoblack on time=0 alpha=1
    exit_pause_menu immediately
    custom_mission_new_hero mission_pak=<mission_pak>
    ChangeMission mission_pak=<mission_pak> reload=1
endscript
