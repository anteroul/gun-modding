// The game's own script, which also serves the gunsmith.
script m_s_store1
    checkpointstart <...>
    <state>=NOTHING
    COIM_PreAllocate peds=30
    begin
        GetCurrentCheckPointStageAndState <...>
        switch <stage>
            case Side_STORE1_Start_Mission
                switch <state>
                    case enter
                        CASE_VERIFY_ENTER state=<state> stage=<stage>
                    case restart
                        CASE_VERIFY_RESTART state=<state> stage=<stage>
                    case main
                        ClearAllMissionFlags
                        CheckPointInit array=M_S_STORE1_Checkpoints stage=Side_STORE1_Start_Mission
                        CASE_VERIFY_MAIN state=<state> stage=<stage>
                        // 3 is the gunsmith.
                        if not (WhichStore=3)
                            change WhichStore=0
                        endif
                        StartStore
                        begin
                            if (in_store=0)
                                break
                            else
                                if not ScreenElementExists id=helper_text_line_1
                                    if ScreenElementExists id=store_helper_bar_anchor
                                        create_helper_text helper_text_elements=store_helper_text parent=store_helper_bar_anchor
                                    endif
                                endif
                                roll_cash_display
                            endif
                            wait 1 frame
                        repeat
                    case exit
                        CASE_VERIFY_EXIT state=<state> stage=<stage>
                endswitch
            default
                CheckPointDefaultState <...>
        endswitch
    repeat
endscript
