// One game at poker_table, with no tournaments. It ends in poker_finish when
// someone has all the chips or Colton is out of them, or in
// TexasHoldEmDialog_Go_Quit when he leaves. The mission is never completed.
script m_s_the
    checkpointstart <...>
    <state>=NOTHING
    SetAnalogStickActiveForMenus 1
    begin
        GetCurrentCheckPointStageAndState <...>
        if (<state>=main)
            CASE_VERIFY_MAIN state=<state> stage=<stage>
            TexasHoldEm_InitGame round=(poker_table.round)
            block
        else
            CheckPointDefaultState <...>
        endif
    repeat
endscript


// What Colton's chips are worth, rounded down. The ones in the pot aren't his.
script poker_get_winnings
    TexasHoldEm_GetPlayerInfo index=0
    return chips=<chips> winnings=(<chips> / (poker_table.chips_per_dollar))
endscript


// The game is over.
script poker_finish
    change do_not_continue_poker=1
    if GotParam lost
        FormatText textname=text "That was your last chip. Your $%b is gone." b=(poker_table.buy_in)
        <title>="YOU'RE BROKE"
    else
        poker_get_winnings
        FormatText textname=text "You cleaned out the table and leave with $%w." w=<winnings>
        <title>="YOU WIN!"
        // For the afterword mod: one of the players is waiting outside.
        if (poker_location=1)
            SetGlobalFlag flag=POKER_EMPIRE_WON
        endif
    endif
    killspawnedscript name=TexasHoldEm_Thread_Check_For_Quit
    killspawnedscript name=TexasHoldEm_Thread_CheckForCheatSheet
    if ScreenElementExists id=MS_THE_quit_ui
        DestroyScreenElement id=MS_THE_quit_ui
    endif
    if ScreenElementExists id=dialog_box_anchor
        dialog_box_exit bg_anchor_id=dialog_bg_anchor anchor_id=dialog_box_anchor
    endif
    create_snazzy_dialog_box {
    title=<title>
    text=<text>
    pos=(320.0, 240.0)
    buttons=[
    { font=small text="LEAVE" pad_choose_script=TexasHoldEmDialog_Go_Quit }
    ]
    }
endscript


// Colton has all the chips.
script TexasHoldEmDialog_Done
    poker_finish
endscript


// Leaves the table and cashes in.
script TexasHoldEmDialog_Go_Quit
    poker_get_winnings
    set_cash amount=(store_cash + <winnings>)
    change do_not_continue_poker=1
    change defer_pulled_pad_start=1
    Texas_Holdem_Quit_Cleanup quit
    ExitSideMission
endscript


// The game's own script, but it says what leaving now is worth.
script confirm_the_quit
    wait 1 gameframe
    if ScreenElementExists id=dialog_box_anchor
        dialog_box_exit bg_anchor_id=dialog_bg_anchor anchor_id=dialog_box_anchor
    endif
    change do_not_continue_poker=1
    poker_get_winnings
    FormatText textname=text "You have %c chips. Cash them in for $%w and leave?" c=<chips> w=<winnings>
    create_snazzy_dialog_box {
    title=str_m_s_the_quit_poker_title
    text=<text>
    pos=(320.0, 240.0)
    pad_back_script=<BackScript>
    buttons=[
    { font=small text=str_m_s_the_quit_poker_no pad_choose_script=TexasHoldEmDialog_Go_Continue }
    { font=small text=str_m_s_the_quit_poker_yes pad_choose_script=TexasHoldEmDialog_Go_Quit }
    ]
    }
endscript


// The game's own script, but losing the last chip ends in poker_finish and not in
// a failed mission.
script TexasHoldEmDialog_Continue
    if (TEXAS_HOLDEM_PRINT_ALL_FUNCTIONS > 0)
        printf tty=6 "TexasHoldEmDialog_Continue()"
    endif
    TexasHoldEm_Continue
    TexasHoldEm_UpdateAllOnScreenStats
    TexasHoldEm_GetTableInfo
    if (<round>=0)
        if (<round_state>=1)
            TexasHoldEm_FadeOutAllCards
            if IsCreated hero
                hero:obj_spawnscriptlater TexasHoldEm_Thread_CheckForCheatSheet
                hero:obj_spawnscriptlater TexasHoldEm_Thread_Check_For_Quit
            endif
            if (TEXAS_HOLDEM_PLAY_SOUNDS > 0)
                SpawnSound GUN_SFX_CardShuffle
                wait 2 second
                SpawnSound GUN_SFX_CardShuffle
                wait 2 second
                SpawnSound GUN_SFX_CardDeal
                wait 25 frames
                SpawnSound GUN_SFX_CardDeal
                wait 25 frames
                SpawnSound GUN_SFX_CardDeal
                wait 25 frames
                SpawnSound GUN_SFX_CardDeal
                wait 25 frames
                SpawnSound GUN_SFX_CardDeal
                wait 60 frames
                SpawnSound GUN_SFX_CardDeal
                wait 25 frames
                SpawnSound GUN_SFX_CardDeal
                wait 25 frames
                SpawnSound GUN_SFX_CardDeal
                wait 25 frames
                SpawnSound GUN_SFX_CardDeal
                wait 25 frames
                SpawnSound GUN_SFX_CardDeal
                wait 25 frames
            endif
        endif
    endif
    if (<poker_game_lost> > 0)
        change do_not_continue_poker=1
        TexasHoldEm_FadeOutAllCards
        DoScreenElementMorph id=holdem_table_pot alpha=0 time=0.5
        if ScreenElementExists id=the_table_info
            DestroyScreenElement id=the_table_info
        endif
        DestroyScreenElement_IfExists id=holdem_player0_name
        DestroyScreenElement_IfExists id=holdem_player0_chips
        DestroyScreenElement_IfExists id=holdem_player0_triangle
        DestroyScreenElement_IfExists id=holdem_player0_flourish
        DestroyScreenElement_IfExists id=holdem_player0_card0_highlight
        DestroyScreenElement_IfExists id=holdem_player0_card1_highlight
        DestroyScreenElement_IfExists id=holdem_player1_name
        DestroyScreenElement_IfExists id=holdem_player1_chips
        DestroyScreenElement_IfExists id=holdem_player1_triangle
        DestroyScreenElement_IfExists id=holdem_player1_flourish
        DestroyScreenElement_IfExists id=holdem_player1_card0_highlight
        DestroyScreenElement_IfExists id=holdem_player1_card1_highlight
        DestroyScreenElement_IfExists id=holdem_player2_name
        DestroyScreenElement_IfExists id=holdem_player2_chips
        DestroyScreenElement_IfExists id=holdem_player2_triangle
        DestroyScreenElement_IfExists id=holdem_player2_flourish
        DestroyScreenElement_IfExists id=holdem_player2_card0_highlight
        DestroyScreenElement_IfExists id=holdem_player2_card1_highlight
        DestroyScreenElement_IfExists id=holdem_player3_name
        DestroyScreenElement_IfExists id=holdem_player3_chips
        DestroyScreenElement_IfExists id=holdem_player3_triangle
        DestroyScreenElement_IfExists id=holdem_player3_flourish
        DestroyScreenElement_IfExists id=holdem_player3_card0_highlight
        DestroyScreenElement_IfExists id=holdem_player3_card1_highlight
        DestroyScreenElement_IfExists id=holdem_player4_name
        DestroyScreenElement_IfExists id=holdem_player4_chips
        DestroyScreenElement_IfExists id=holdem_player4_triangle
        DestroyScreenElement_IfExists id=holdem_player4_flourish
        DestroyScreenElement_IfExists id=holdem_player4_card0_highlight
        DestroyScreenElement_IfExists id=holdem_player4_card1_highlight
        DestroyScreenElement_IfExists id=holdem_fx_deck
        killspawnedscript name=TexasHoldEm_Thread_Check_For_Quit
        if ScreenElementExists id=MS_THE_quit_ui
            DestroyScreenElement id=MS_THE_quit_ui
        endif
        poker_finish lost
    endif
    if (<poker_game_won> > 0)
        wait 2 seconds
        TexasHoldEmDialog_Done
    endif
endscript
