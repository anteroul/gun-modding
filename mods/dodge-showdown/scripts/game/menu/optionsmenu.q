// SAVE GAME does nothing in a custom mission: its hero is a throwaway one.
script create_save_menu
    GetMissionName
    if (<mission>=m_test)
        show_not_implemented
        return
    endif
    create_save_menu_guts
endscript
