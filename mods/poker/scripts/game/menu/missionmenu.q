// The game's own script, but both card dealers stay on the map. It showed one at
// a time, and none after the last tournament.
script add_mission_elements
    block_for_pause_pak
    if not ScreenElementExists id=mission_map_elements_anchor
        return
    endif
    SetScreenElementLock id=mission_map_elements_anchor off
    mission_map_anchor:getsingletag Zoom
    hero:heroinfo_getmainmission
    if (<main_mission>=m_js)
        DoScreenElementMorph id=mission_map_bigicon alpha=1 time=0
        DoScreenElementMorph id=mission_overview_head alpha=1 time=0
        SetScreenElementProps id=mission_map_bigicon texture=(mission_information.m_js.Icon)
        DoScreenElementMorph id=mission_map_bigicon_bg rgba=(map_colors.map_element_Main)
        SetScreenElementProps id=mission_overview_titletext text=(mission_information.m_js.title)
        SetScreenElementProps id=mission_overview_bodytext text=(mission_information.m_js.text)
        SetScreenElementProps id=mission_overview_head texture=(mission_information.m_js.head)
        mission_update_helper_text show_select=0
    endif
    if (missionlinks.<main_mission>.type=main)
        printf "Main mission: %a" a=<main_mission>
        GetUnlockedMissions no_sides
    else
        GetUnlockedMissions
        // The Dodge dealer (m_s_the) drops off the list after the last
        // tournament. The one in Empire (M_S_THE2) stays: add him back.
        <has_dodge>=0
        <has_empire>=0
        <index>=0
        GetArraySize unlocked_missions
        begin
            if ((<unlocked_missions> [ <index> ])=m_s_the)
                <has_dodge>=1
            endif
            if ((<unlocked_missions> [ <index> ])=M_S_THE2)
                <has_empire>=1
            endif
            <index>=(<index> + 1)
        repeat <array_size>
        if ((<has_empire>=1) && (<has_dodge>=0))
            AddArrayElement array=<unlocked_missions> element=m_s_the
            <unlocked_missions>=<array>
        endif
    endif
    GetArraySize unlocked_missions
    mission_map_anchor:getsingletag map_params
    index=0
    GetMissionName
    active_index=0
    begin
        if not (<index>=<main_mission_index>)
            <current_struct>=(side_mission_information.(<unlocked_missions> [ <index> ]))
        else
            if not StructureContains structure=(mission_information) (<unlocked_missions> [ <index> ])
                <current_struct>=(mission_information. #"Default")
            else
                <current_struct>=(mission_information.(<unlocked_missions> [ <index> ]))
            endif
        endif
        if (<mission>=(<current_struct>.id))
            active_index=<index>
        else
            color=(map_colors.map_element_inactive)
        endif
        if (<index>=<main_mission_index>)
            create_mission_map_element {
            id=(<current_struct>.id)
            coords=(<current_struct>.pos)
            scale=<scale>
            map_scale=(<map_params>.scale)
            pixel_origin=(<map_params>.pixel_origin)
            color=(map_colors.map_element_Main)
            element_scale=0.5
            texture=(<current_struct>.Icon)
            tooltip=(<current_struct>.tooltip)
            tooltip_offset=(<current_struct>.tooltip_offset)
            tooltip_color=(<current_struct>.tooltip_color)
            main_mission
            }
        else
            ShowMapElement=0
            if ShouldEnterSideMission side_mission=(<unlocked_missions> [ <index> ])
                <ShowMapElement>=1
            endif
            // The dealers always have a table.
            if (((<unlocked_missions> [ <index> ])=m_s_the) || ((<unlocked_missions> [ <index> ])=M_S_THE2))
                <ShowMapElement>=1
            endif
            if (<ShowMapElement>=1)
                create_mission_map_element {
                id=(<current_struct>.id)
                coords=(<current_struct>.pos)
                scale=<scale>
                map_scale=(<map_params>.scale)
                pixel_origin=(<map_params>.pixel_origin)
                color=<color>
                element_scale=0.5
                texture=(<current_struct>.Icon)
                tooltip=(<current_struct>.tooltip)
                tooltip_offset=(<current_struct>.tooltip_offset)
                tooltip_color=(<current_struct>.tooltip_color)
                }
            endif
        endif
        index=(<index> + 1)
    repeat <array_size>
    mission_map_anchor:settags missions=<unlocked_missions> current_index=<active_index> main_mission_index=<main_mission_index>
    SetScreenElementProps {
    id=map_menu_anchor
    event_handlers=[ { pad_left scroll_mission_selection params={ left } }
    { pad_right scroll_mission_selection params={ right } } ]
    }
    SetScreenElementLock id=mission_map_elements_anchor on
    scroll_mission_selection right initial_scroll
    change mission_menu_loading=0
    restore_start_key_binding
endscript
