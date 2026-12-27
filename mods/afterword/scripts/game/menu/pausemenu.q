// The game's own script without its Xbox Live parts, plus AFTERWORD: the strangers'
// missions that are done, to play again.
script create_pause_root
    if ScreenElementExists id=debug_pause_build_version
        DestroyScreenElement id=debug_pause_build_version
    endif
    GetMissionTextString
    change mission_objective_title=<mission_name_string>
    if afterword_can_replay
        pause_menu_struct=[
        { text="MAPS" pad_choose_script=create_mission_menu id=maps_button hilite_scale=0.2 }
        { text="SADDLEBAG" pad_choose_script=create_inventory_menu id=saddlebag_button hilite_scale=2.0 }
        { text="STATS" pad_choose_script=stats_create_menu id=stats_button hilite_scale=0.4 }
        { text="AFTERWORD" pad_choose_script=create_afterword_menu id=afterword_button hilite_scale=2.2 }
        { text="OPTIONS" pad_choose_script=create_options_menu id=options_button hilite_scale=1.3 }
        { text="SAVE GAME" pad_choose_script=create_save_menu id=options_save hilite_scale=2.4 }
        { text="END MISSION" pad_choose_script=create_abort_dialog id=abort_button hilite_scale=3.0 }
        { text="QUIT" pad_choose_script=create_quit_dialog id=quit_button hilite_scale=0.0 }
        ]
    else
        pause_menu_struct=[
        { text="MAPS" pad_choose_script=create_mission_menu id=maps_button hilite_scale=0.2 }
        { text="SADDLEBAG" pad_choose_script=create_inventory_menu id=saddlebag_button hilite_scale=2.0 }
        { text="STATS" pad_choose_script=stats_create_menu id=stats_button hilite_scale=0.4 }
        { text="OPTIONS" pad_choose_script=create_options_menu id=options_button hilite_scale=1.3 }
        { text="SAVE GAME" pad_choose_script=create_save_menu id=options_save hilite_scale=2.4 }
        { text="END MISSION" pad_choose_script=create_abort_dialog id=abort_button hilite_scale=3.0 }
        { text="QUIT" pad_choose_script=create_quit_dialog id=quit_button hilite_scale=0.0 }
        ]
    endif
    make_left_menu pad_back_script=exit_pause_menu menu_struct=<pause_menu_struct> title="PAUSE"
    block_for_pause_pak
    create_mission_objective
endscript


// Only from free roam: the game keeps one side mission's way back.
script afterword_can_replay
    GetMissionName
    if not (<mission>=m_s_master)
        if not (<mission>=m_jh_intro)
            return false
        endif
    endif
    hero:heroinfo_getmainmission
    if not (<main_mission>=m_jh_intro)
        return false
    endif
    GetArraySize afterword_strangers
    <index>=0
    begin
        <done>=((afterword_strangers [ <index> ]).done)
        if getGlobalFlag flag=<done>
            return true
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    return false
endscript


script create_afterword_menu
    make_left_menu title="AFTERWORD" pad_back_script=create_pause_root
    GetArraySize afterword_strangers
    <index>=0
    begin
        <who>=(afterword_strangers [ <index> ])
        <done>=(<who>.done)
        <mission>=(<who>.mission)
        if getGlobalFlag flag=<done>
            make_left_menu_item {
            id=(<who>.button)
            text=(missionlinks.<mission>.text)
            hilite_scale=2.6
            pad_choose_script=afterword_replay
            pad_choose_params={ mission=<mission> stage=(<who>.stage) }
            index=<index>
            }
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    FireEvent type=focus target=pause_left_menu
endscript


script afterword_replay
    fadetoblack on time=0 alpha=1
    exit_pause_menu immediately
    spawnscriptlater noqbid afterword_enter params={ mission=<mission> stage=<stage> }
endscript
