// SAVE GAME does nothing in a custom mission: its hero is a throwaway one.
script create_save_menu
    GetMissionName
    if StructureContains structure=(missionlinks.<mission>) custom_mission
        show_not_implemented
        return
    endif
    if StructureContains structure=(missionlinks.<mission>) stranger
        show_not_implemented
        return
    endif
    create_save_menu_guts
endscript
