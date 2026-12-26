// Adds CUTSCENES to the leftover debug menu (pause, OPTIONS, GUN).

// The game's own script plus the CUTSCENES line.
script create_debug_menu
    debug_menu_struct=[
    { id=debug_mission text="MISSIONS" pad_choose_script=create_debug_mission_menu hilite_scale=1.7 }
    { id=debug_unused_cutscenes text="CUTSCENES" pad_choose_script=create_debug_unused_cutscene_menu hilite_scale=2.0 }
    { id=debug_check text="CHECKPOINTS" pad_choose_script=create_checkpoint_menu hilite_scale=3.1 }
    { id=debug_toggle text="TOGGLE HELP" pad_choose_script=ToggleHelp hilite_scale=3.1 }
    ]
    helper_text_elements=[
    { text="\mm\mn SCROLL" }
    { text="\m0 SELECT" }
    { text="\m1 BACK" }
    ]
    make_left_menu menu_struct=<debug_menu_struct> title="GUN" pad_back_script=create_options_menu helper_text_elements=<helper_text_elements>
    if not FinalBuild
        if GotExtraMem
            add_internal_debug_options
        endif
    endif
    if not cd
        if not ScreenElementExists id=debug_pause_build_version
            GetBuildVersion
            CreateScreenElement {
            id=debug_pause_build_version
            parent=pause_left_anchor
            type=textelement
            text=<buildversion>
            dims=(200.0, 0.0)
            pos=(40.0, 0.0)
            just=[ left top ]
            rgba=[ 128 128 128 80 ]
            font=dialog
            scale=(1.0, 0.7)
            z_priority=2500
            shadow
            shadow_rgba=[ 0 0 0 128 ]
            shadow_offs=(1.0, 1.0)
            }
        endif
    endif
endscript


// Same kind of list on the right as MISSIONS has. custom_mission_choose asks
// before leaving the current game.
script create_debug_unused_cutscene_menu
    make_right_menu scrolling title="CUTSCENES" debug=debug menu_struct=unused_cutscenes_list
endscript


unused_cutscenes_list = [
    { id=unused_cut_js_igc text="HOLLISTER" pad_choose_script=custom_mission_choose pad_choose_params={ mission_pak=UNUSED_JS_IGC_CUT } hilite_scale=1.9 }
    { id=unused_cut_hoodoo_intro text="SETH" pad_choose_script=custom_mission_choose pad_choose_params={ mission_pak=UNUSED_HOODOO_INTRO_CUT } hilite_scale=0.7 }
    { id=unused_cut_ss_outro text="SOAPY" pad_choose_script=custom_mission_choose pad_choose_params={ mission_pak=UNUSED_SS_OUTRO_CUT } hilite_scale=0.9 }
    { id=unused_cut_test_a text="TEST A" pad_choose_script=custom_mission_choose pad_choose_params={ mission_pak=UNUSED_TEST_A_CUT } hilite_scale=1.0 }
    { id=unused_cut_test_b text="TEST B" pad_choose_script=custom_mission_choose pad_choose_params={ mission_pak=UNUSED_TEST_B_CUT } hilite_scale=1.0 }
]
