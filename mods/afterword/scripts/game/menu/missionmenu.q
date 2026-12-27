// The map shows a stranger once Colton has met him, until the job is done.
// They have their own list: the engine reads side_mission_information too, and
// crashes on a mission that isn't the game's.
afterword_map_information = {
    afterword_hunter = {
        id = missionmenu_afterword_hunter
        title = "Stranger: THE HUNTER"
        text = "HE PAYS $5 FOR 12 DEAD BUFFALO."
        pos = (29578.0, -1362.0, -10631.0)
        Icon = map_icon_hunt
        head = map_head_3
        tooltip = "HUNTER"
        tooltip_offset = (0.0, -40.0)
        tooltip_color = [ 120 115 105 128 ]
    }
    m_night_train = {
        id = missionmenu_afterword_train
        title = "Stranger: THE CONDUCTOR"
        text = "MAGRUDER'S LAST GOLD LEAVES DODGE TONIGHT."
        pos = (49977.0, -1201.0, -9500.0)
        Icon = map_icon_guntrick
        head = map_head_3
        tooltip = "CONDUCTOR"
        tooltip_offset = (0.0, -40.0)
        tooltip_color = [ 120 115 105 128 ]
    }
}

// stage is where the mission starts, button its line under AFTERWORD.
afterword_strangers = [
    { mission=afterword_hunter met=AFTERWORD_HUNTER_MET done=AFTERWORD_HUNTER_DONE stage=Side_HB_Start_Mission button=afterword_again_hunter }
    { mission=m_night_train met=AFTERWORD_TRAIN_MET done=AFTERWORD_TRAIN_DONE stage=ride button=afterword_again_train }
]

// The game's own script, plus the last line.
script create_mission_map
    if not GotParam Zoom
        mission_map_anchor:getsingletag Zoom
    endif
    if (<Zoom>=0)
        <#"Default">= #"Default"
    endif
    SetScreenElementLock id=mission_map_anchor off
    CreateScreenElement {
    id=mission_map_fow_anchor
    parent=mission_map_anchor
    type=ContainerElement
    scale=(0.9, 0.85)
    }
    CreateScreenElement {
    id=map_clear2
    type=SpriteElement
    parent=mission_map_fow_anchor
    texture=map_clear
    scale=(80.0, 40.0)
    rgba=[ 128 128 128 128 ]
    just=[ left top ]
    z_priority=212
    blend=add
    no_zwrite
    }
    if GotParam #"Default"
        choose_best_map #"Default"
    else
        choose_best_map
    endif
    mission_map_anchor:settags map_params=<best_map>
    show_zoom=1
    if mission_map_anchor:getsingletag map_params
        if StructureContains structure=(<map_params>.map_info) no_zoom
            <show_zoom>=0
        endif
        if GotParam #"Default"
            choose_best_map
        else
            choose_best_map #"Default"
        endif
        if (((<map_params>.map_info).id)=((<best_map>.map_info).id))
            <show_zoom>=0
        endif
    endif
    mission_map_anchor:settags show_zoom=<show_zoom>
    mission_update_helper_text
    spawnscriptlater block_for_pause_pak params={ callback=set_mission_map_async_elements }
    spawnscriptlater afterword_map_icons
endscript


// Add the strangers after the map has put up its own icons. The missions tag
// can't be read before that: the game crashes.
script afterword_map_icons
    begin
        if not ScreenElementExists id=mission_map_anchor
            return
        endif
        if (mission_menu_loading=0)
            break
        endif
        wait 1 gameframe
    repeat
    mission_map_anchor:getsingletag missions
    hero:heroinfo_getmainmission
    if (missionlinks.<main_mission>.type=main)
        return
    endif
    mission_map_anchor:getsingletag map_params
    <scalex>=(512.0 / (<map_params>.size.(1.0, 0.0)))
    <scalez>=(256.0 / (<map_params>.size.(0.0, 1.0)))
    <scale>=((<scalex> * (1.0, 0.0)) + (<scalez> * (0.0, 1.0)))
    SetScreenElementLock id=mission_map_elements_anchor off
    GetArraySize afterword_strangers
    <count>=<array_size>
    <index>=0
    begin
        <who>=(afterword_strangers [ <index> ])
        <met>=(<who>.met)
        <done>=(<who>.done)
        <stranger>=(<who>.mission)
        if getGlobalFlag flag=<met>
            if afterword_open done=<done>
                <info>=(afterword_map_information.<stranger>)
                create_mission_map_element {
                id=(<info>.id)
                coords=(<info>.pos)
                scale=<scale>
                map_scale=(<map_params>.scale)
                pixel_origin=(<map_params>.pixel_origin)
                color=(map_colors.map_element_inactive)
                element_scale=0.5
                texture=(<info>.Icon)
                tooltip=(<info>.tooltip)
                tooltip_offset=(<info>.tooltip_offset)
                tooltip_color=(<info>.tooltip_color)
                }
                AddArrayElement array=<missions> element=<stranger>
                <missions>=<array>
            endif
        endif
        <index>=(<index> + 1)
    repeat <count>
    SetScreenElementLock id=mission_map_elements_anchor on
    mission_map_anchor:settags missions=<missions>
endscript


script afterword_side_info
    if StructureContains structure=(afterword_map_information) <mission>
        return current_struct=(afterword_map_information.<mission>)
    endif
    return current_struct=(side_mission_information.<mission>)
endscript


// The game's own script, but it finds the strangers too.
script scroll_mission_selection
    if not ScreenElementExists id=mission_map_anchor
        return
    endif
    mission_map_anchor:getsingletag current_index
    mission_map_anchor:getsingletag missions
    mission_map_anchor:getsingletag main_mission_anchor
    mission_map_anchor:getsingletag main_mission_index
    GetArraySize missions
    if not (<current_index>=<main_mission_index>)
        afterword_side_info mission=(<missions> [ <current_index> ])
    else
        if not StructureContains structure=(mission_information) (<missions> [ <current_index> ])
            <current_struct>=(mission_information. #"Default")
        else
            <current_struct>=(mission_information.(<missions> [ <current_index> ]))
        endif
    endif
    mission_selection_unfocus <current_struct>
    GetMissionName
    begin
        if GotParam left
            current_index=(<current_index> -1)
            if (<current_index>= -1)
                current_index=(<array_size> -1)
            endif
        endif
        if GotParam right
            current_index=(<current_index> + 1)
            if (<current_index>=<array_size>)
                current_index=0
            endif
        endif
        if not (<current_index>=<main_mission_index>)
            afterword_side_info mission=(<missions> [ <current_index> ])
            <main_mission>=0
        else
            <main_mission>=1
            if not StructureContains structure=(mission_information) (<missions> [ <current_index> ])
                <current_struct>=(mission_information. #"Default")
            else
                <current_struct>=(mission_information.(<missions> [ <current_index> ]))
            endif
        endif
        if ScreenElementExists id=(<current_struct>.id)
            break
        else
            if (<array_size> < 2)
                break
            endif
        endif
    repeat <array_size>
    if ScreenElementExists id=mission_map_anchor
        mission_map_anchor:settags current_index=<current_index>
        mission_selection_focus { (<current_struct>) mission=(<missions> [ <current_index> ]) main=<main_mission> }
        StartRendering
    endif
    index=0
    begin
        if not (<index>=<main_mission_index>)
            afterword_side_info mission=(<missions> [ <index> ])
        else
            if not StructureContains structure=(mission_information) (<missions> [ <index> ])
                <current_struct>=(mission_information. #"Default")
            else
                <current_struct>=(mission_information.(<missions> [ <index> ]))
            endif
        endif
        if not (<index>=<current_index>)
            if ScreenElementExists id=(<current_struct>.id)
                DoScreenElementMorph id=(<current_struct>.id) alpha=0.8 time=0.1
            endif
        endif
        index=(<index> + 1)
    repeat <array_size>
    if (<array_size> > 1)
        DoScreenElementMorph id=mission_map_left_arrow alpha=1 time=0
        DoScreenElementMorph id=mission_map_right_arrow alpha=1 time=0
        if not GotParam initial_scroll
            killspawnedscript id=pulse_scroll_arrow_id
            spawnscriptlater pulse_scroll_arrow id=pulse_scroll_arrow_id params={ <...> }
        endif
    endif
endscript
