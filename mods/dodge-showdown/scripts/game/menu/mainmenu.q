// create_main_menu and main_menu_elements are the game's own scripts (from
// pakhi/qb.pak.xbx) with small additions; the rest is new.

script create_main_menu fade_in=1 from_attract_mode=0
    fadetoblack on time=0 alpha=1
    BX_SetValues
    change attempted_xbox_autoload=1
    destroy_weapon_menu_immediately
    GetValueFromVolume sfxvol
    <sfx_vol>=<value>
    SetSfxVolume 0
    change main_menu_vibration=false
    if VibrationIsOn 0
        change main_menu_vibration=true
        VibrationOff 0
    endif
    printf "Entering Main Menu"
    change main_menu_is_active=true
    change InLiveMenus=0
    change hide_hud=1
    change main_menu_first_run=0
    hide_panel_stuff
    hero:herohealth_heal amount=100
    SetGlobalFlag flag=cheat_invincible
    apply_immediate_cheat_effects cheat=cheat_invincible
    if (<from_attract_mode>=0)
        change auto_loaded_mission=0
    else
        if not (handled_first_input=1)
        endif
        if (IsXenon)
            change handled_first_input=0
        endif
    endif
    hero:heroinfo_getmainmission
    // Custom missions run on a throwaway hero. Drop it on the way back here,
    // so the menu never offers to continue or save it over real progress.
    if (<main_mission>=m_test)
        hero:initialize_hero_new_game
        <main_mission>=m_mainmenu
    endif
    if ((<main_mission>=m_mainmenu) || (no_load=1))
        <main_mission>=(First_Mission)
    else
        if (<from_attract_mode>=0)
            change auto_loaded_mission=<main_mission>
        endif
    endif
    DisableLockBlessedHorses
    change showdown_activated=0
    change innocent_kills_count=0
    change counter_initialized=0
    change health=0
    hide_mission_meter
    SetPedlifeMode mode= #"Default"
    killspawnedscript name=pedlifespawner
    killspawnedscript name=ShowDown_LifePeds_Change_Behavior
    spawnscriptlater pedlifespawner
    GetMissionName
    if not (<mission>=m_mainmenu)
        ChangeMission mission_pak=m_mainmenu run_exitscripts=0
    endif
    hero:heroinfo_setmainmission mission=<main_mission>
    get_zone_name_for_mission mission=<main_mission>
    JumpToZone zone=<zone_name> quick
    if StructureContains structure=(missionlinks.<main_mission>) time
        Set_Current_Time time=(missionlinks.<main_mission>.time)
    else
        Set_Current_Time time=afternoon
    endif
    hero:Teleport position=(0.0, 0.0, 0.0)
    get_zone_restart_node zone_name=<zone_name>
    <node_pos>=(<restart_node>.pos)
    start_mainmenu_attractmode_timer
    if ScreenElementExists id=startup_main_menu_anchor
        DestroyScreenElement id=startup_main_menu_anchor
    else
        if ScreenElementExists id=main_menu_vmenu
            DestroyScreenElement id=main_menu_vmenu
        endif
    endif
    hero:hide
    hero:disableplayerinput
    hero:getcameraid
    <cameraid>:disableplayerinput
    kill_start_key_binding
    hide_panel_stuff time=0
    Kill_MissionObjective
    FinishPendingZoneLoads
    wait 2 gameframes
    parsenodearray block
    wait 2 gameframes
    main_menu_elements create
    spawnscriptlater restore_main_menu_sfx params={ sfx_vol=<sfx_vol> }
    StartMusicTrack track="music\vag\songs\ColtTravels" loop
    MainMenu_Gag_DeInit
    spawnscriptlater MainMenu_Gag_Control
    PlayIGCCam Controlscript=main_menu_camera_effects params={ node_pos=<node_pos> zone_name=<zone_name> }
    if (<fade_in>=1)
        fadetoblack on time=1.0 alpha=0.0
    else
        fadetoblack off time=0.0 alpha=0.0
    endif
    SetAnalogStickActiveForMenus 1
    printf "END OF MAIN MENU"
    printstruct <...>
endscript


script main_menu_elements
    if GotParam destroy
        if ScreenElementExists id=startup_main_menu_anchor
            DestroyScreenElement id=startup_main_menu_anchor
        endif
    else
        if ScreenElementExists id=startup_main_menu_anchor
            return
        endif
        SetMenuAutoRepeatTimes (0.2, 0.15)
        SetScreenElementLock id=root_window off
        CreateScreenElement {
        id=startup_main_menu_anchor
        parent=root_window
        type=ContainerElement
        pos=(320.0, 80.0)
        scale=0.8
        just=[ center top ]
        allow_expansion
        }
        SetScreenElementLock id=startup_main_menu_anchor off
        CreateScreenElement {
        id=main_menu_gun_logo
        parent=startup_main_menu_anchor
        type=SpriteElement
        pos=(0.0, 0.0)
        texture=logo_gun_white_128
        rgba=[ 100 100 100 128 ]
        z_priority=1
        scale=(1.5, 1.2)
        just=[ center top ]
        scale360=0.5
        }
        CreateScreenElement {
        id=main_menu_glow_group
        parent=startup_main_menu_anchor
        type=ContainerElement
        pos=(main_menu_properties.glow_pos)
        scale=(5.5, 5.5)
        just=[ center top ]
        }
        if (auto_loaded_mission=0)
            DoScreenElementMorph id=main_menu_glow_group scale=(5.5, 4.125) pos=(main_menu_properties.glow_pos_small) time=0
        endif
        CreateScreenElement {
        id=main_menu_bg_glow_TL
        parent=main_menu_glow_group
        type=SpriteElement
        pos=(0.0, 0.0)
        texture=gradient_radial_smooth
        rgba=(main_menu_colors.glow)
        z_priority=1
        scale=1
        flip_v
        just=[ right bottom ]
        blend=add
        no_zwrite
        scale360=0.5
        }
        CreateScreenElement {
        id=main_menu_bg_glow_TR
        parent=main_menu_glow_group
        type=SpriteElement
        pos=(32.0, -32.0)
        texture=gradient_radial_smooth
        rgba=(main_menu_colors.glow)
        z_priority=1
        scale=1
        just=[ bottom left ]
        blend=add
        no_zwrite
        scale360=0.5
        }
        CreateScreenElement {
        id=main_menu_bg_glow_BL
        parent=main_menu_glow_group
        type=SpriteElement
        pos=(-32.0, 32.0)
        texture=gradient_radial_smooth
        rgba=(main_menu_colors.glow)
        z_priority=1
        scale=1
        flip_v
        flip_h
        just=[ top right ]
        blend=add
        no_zwrite
        scale360=0.5
        }
        CreateScreenElement {
        id=main_menu_bg_glow_BR
        parent=main_menu_glow_group
        type=SpriteElement
        pos=(0.0, 0.0)
        texture=gradient_radial_smooth
        rgba=(main_menu_colors.glow)
        z_priority=1
        scale=1
        flip_h
        just=[ top left ]
        blend=add
        no_zwrite
        scale360=0.5
        }
        if (auto_loaded_mission=0)
            if (IsXbox)
                main_menu_struct=[
                { id=newgame_link text="NEW GAME" pad_choose_script=main_menu_goto_newgame hilite_scale=0.8 }
                { id=loadgame_link text="LOAD GAME" pad_choose_script=main_menu_goto_loadgame hilite_scale=1.0 }
                { id=custom_link text="CUSTOM MISSIONS" pad_choose_script=main_menu_goto_custom hilite_scale=1.8 }
                { id=options_link text="OPTIONS" pad_choose_script=main_menu_goto_options hilite_scale=0.4 }
                { id=quit_link text="QUIT GAME" pad_choose_script=main_menu_goto_quit hilite_scale=1.0 }
                ]
                DoScreenElementMorph id=main_menu_glow_group scale=(5.5, 5.5) pos=(main_menu_properties.glow_pos_small) time=0
            else
                main_menu_struct=[
                { id=newgame_link text="NEW GAME" pad_choose_script=main_menu_goto_newgame hilite_scale=0.8 }
                { id=loadgame_link text="LOAD GAME" pad_choose_script=main_menu_goto_loadgame hilite_scale=1.0 }
                { id=options_link text="OPTIONS" pad_choose_script=main_menu_goto_options hilite_scale=0.4 }
                ]
                DoScreenElementMorph id=main_menu_glow_group scale=(5.5, 4.125) pos=(main_menu_properties.glow_pos_small) time=0
            endif
        else
            if (IsXbox)
                main_menu_struct=[
                { id=continue_link text="CONTINUE" pad_choose_script=main_menu_goto_continue hilite_scale=0.6 }
                { id=newgame_link text="NEW GAME" pad_choose_script=main_menu_goto_newgame hilite_scale=0.8 }
                { id=loadgame_link text="LOAD GAME" pad_choose_script=main_menu_goto_loadgame hilite_scale=1.0 }
                { id=savegame_link text="SAVE GAME" pad_choose_script=main_menu_goto_savegame hilite_scale=1.0 }
                { id=custom_link text="CUSTOM MISSIONS" pad_choose_script=main_menu_goto_custom hilite_scale=1.8 }
                { id=options_link text="OPTIONS" pad_choose_script=main_menu_goto_options hilite_scale=0.4 }
                { id=quit_link text="QUIT GAME" pad_choose_script=main_menu_goto_quit hilite_scale=1.0 }
                ]
                DoScreenElementMorph id=main_menu_glow_group scale=(5.5, 7.5) pos=(main_menu_properties.glow_pos_small) time=0
            else
                main_menu_struct=[
                { id=continue_link text="CONTINUE" pad_choose_script=main_menu_goto_continue hilite_scale=0.6 }
                { id=newgame_link text="NEW GAME" pad_choose_script=main_menu_goto_newgame hilite_scale=0.8 }
                { id=loadgame_link text="LOAD GAME" pad_choose_script=main_menu_goto_loadgame hilite_scale=1.0 }
                { id=savegame_link text="SAVE GAME" pad_choose_script=main_menu_goto_savegame hilite_scale=1.0 }
                { id=options_link text="OPTIONS" pad_choose_script=main_menu_goto_options hilite_scale=0.4 }
                ]
                DoScreenElementMorph id=main_menu_glow_group scale=(5.5, 6.5) pos=(main_menu_properties.glow_pos_small) time=0
            endif
        endif
        CreateScreenElement {
        id=main_menu_vmenu
        parent=startup_main_menu_anchor
        type=vmenu
        pos=(0.0, 83.0)
        dims=(640.0, 480.0)
        scale=(1.1, 0.95)
        just=[ center top ]
        internal_just=[ center top ]
        regular_space_amount=(main_menu_properties.spacing)
        }
        SetScreenElementLock id=main_menu_vmenu off
        GetArraySize main_menu_struct
        <index>=0
        begin
            create_main_menu_item (<main_menu_struct> [ (<index>) ])
            <index>=(<index> + 1)
        repeat <array_size>
        SetScreenElementLock id=main_menu_vmenu on
        SetScreenElementLock id=root_window on
        if IsXbox
            force_first_input_focus=0
            if (attempted_xbox_autoload=0)
                GetMemCardDirectoryListing
                GetMostRecentSave <directorylisting>
                if GotParam MostRecentSave
                    if ScreenElementExists id=xbox_first_input
                        DestroyScreenElement id=xbox_first_input
                    endif
                    CreateScreenElement {
                    id=xbox_first_input
                    parent=startup_main_menu_anchor
                    type=vmenu
                    event_handlers=[
                    { pad_up xbox_handle_first_input }
                    { pad_down xbox_handle_first_input }
                    { pad_choose xbox_handle_first_input }
                    { pad_start xbox_handle_first_input }
                    ]
                    }
                else
                    change attempted_xbox_autoload=1
                    <force_first_input_focus>=1
                    if ScreenElementExists id=xbox_first_input
                        DestroyScreenElement id=xbox_first_input
                    endif
                    CreateScreenElement {
                    id=xbox_first_input
                    parent=startup_main_menu_anchor
                    type=vmenu
                    event_handlers=[
                    { pad_up xbox_handle_first_input params={ no_autoload } }
                    { pad_down xbox_handle_first_input params={ no_autoload } }
                    { pad_choose xbox_handle_first_input params={ no_autoload } }
                    { pad_start xbox_handle_first_input params={ no_autoload } }
                    ]
                    }
                endif
            else
                change no_load=0
            endif
        endif
        if (main_menu_selected_item=0)
            if (auto_loaded_mission=0)
                FireEvent type=focus target=main_menu_vmenu data={ child_id=newgame_link }
            else
                FireEvent type=focus target=main_menu_vmenu data={ child_id=continue_link }
            endif
        else
            FireEvent type=focus target=main_menu_vmenu data={ child_id=(main_menu_selected_item) }
        endif
        if (IsXbox)
            if ((attempted_xbox_autoload=0) || (<force_first_input_focus>=1))
                FireEvent type=unfocus target=main_menu_vmenu
                FireEvent type=focus target=xbox_first_input
            endif
        endif
    endif
endscript


// The missions listed under CUSTOM MISSIONS in the main menu, and under
// GUN > MISSIONS > CUSTOM in the pause options (see pausemenu.q).
// To list another one, add a line here.
custom_missions_list = [
    { id=custom_mission_dodge text="SHOWDOWN" pad_choose_script=custom_mission_choose pad_choose_params={ mission_pak=m_test } hilite_scale=1.7 }
]

script main_menu_goto_custom
    killspawnedscript #{ name=mainmenu_attractmode_timer }
    SpawnScriptNow #{ temporarily_disable_menu_input params={ time=0.35 } }
    main_menu_elements #{ destroy }
    create_custom_missions_menu
endscript


// Set up like the options menu when it's opened from the main menu.
script create_custom_missions_menu
    change options_menu_loading=1
    SetAnalogStickActiveForMenus 1
    create_pause_menu FromMainMenu
    change IsPauseOptions=0
    hero:hide
    hero:disableplayerinput
    hero:getcameraid
    <cameraid>:disableplayerinput
    DoScreenElementMorph id=pause_left_subtitle_text alpha=0 time=0
    SetScreenElementProps {
    id=root_window
    event_handlers=[ { pad_start exit_options_menu params={ FromMainMenu } } ]
    replace_handlers
    }
    fadetoblack off time=0.0 alpha=0.0
    make_left_menu menu_struct=custom_missions_list helper_text_elements=default_helper_text title="CUSTOM"
    SetScreenElementProps { id=pause_left_menu
    event_handlers=[ { pad_back exit_options_menu params={ FromMainMenu } } ]
    replace_handlers
    }
    change options_menu_loading=0
endscript


script custom_mission_choose
    if (main_menu_is_active=true)
        // the menu that runs this script is about to be destroyed
        spawnscriptlater noqbid custom_mission_launch params={ mission_pak=<mission_pak> }
    else
        GetMissionName
        if (<mission>=m_test)
            // already on the throwaway hero: nothing to lose
            spawnscriptlater noqbid custom_mission_launch_paused params={ mission_pak=<mission_pak> }
        else
            create_custom_mission_dialog mission_pak=<mission_pak>
        endif
    endif
endscript


// Same steps as starting a new game, but into a custom mission.
script custom_mission_launch
    fadetoblack on time=0.3 alpha=1.0
    exit_pause_menu immediately
    close_main_menu
    custom_mission_new_hero mission_pak=<mission_pak>
    ChangeMission mission_pak=<mission_pak>
endscript


script custom_mission_new_hero
    wait 1 gameframe
    create_node_flags
    wait 1 gameframe
    create_manual_node_flags
    wait 1 gameframe
    HeroInfo_NewGame
    ClearGlobalFlags
    hero:initialize_hero_new_game
    if StructureContains structure=(missionlinks.<mission_pak>) custom_stats
        hero:heroinfo_setallstats (missionlinks.<mission_pak>.custom_stats)
    endif
    if StructureContains structure=(missionlinks.<mission_pak>) custom_items
        Inventory_Give_Weapons weapons=(missionlinks.<mission_pak>.custom_items)
    endif
    hero:herohealth_reset
endscript


// Missions spawn this with noqbid when they're won: it outlives their pak.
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
