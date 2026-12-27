// Who appears when. A mission no longer counts as unlocked when it's completed,
// so after the last tournament (m_s_the) there was no dealer. M_S_THE2 is unlocked
// and locked together with it, but the game never completes it.
M_S_Master_Nodeflag_Params = #merge {
    nodeflag_m_s_master_the = {
        SideMissions = [ M_S_THE2 ]
    }
    nodeflag_m_s_master_the2 = {
        SideMissions = [ M_S_THE2 ]
    }
}

// Talk to a card dealer until Colton buys in. Sets poker_table.
script poker_block_until_buy_in
    begin
        BlockUntilGoalPed name=str_m_s_master_10 node=<ped_node> side_mission=true
        <tables>=(<regular>)
        if GotParam high_stakes
            if getGlobalFlag flag=ALL_GAME_COMPLETED
                <tables>=(<high_stakes>)
            endif
        endif
        poker_choose_table tables=<tables>
        if (<table> < 0)
        else
            if ((<tables> [ <table> ].buy_in) > store_cash)
                poker_too_poor buy_in=(<tables> [ <table> ].buy_in)
            else
                change poker_table=(<tables> [ <table> ])
                break
            endif
        endif
    repeat
endscript


// Returns table, the index of the one chosen, or -1.
script poker_choose_table
    pausegame
    <first>=(<tables> [ 0 ])
    GetArraySize <tables>
    if (<array_size>=1)
        FormatText textname=descrip "The buy-in is $%b for 100 chips. You have $%c.\n\nThe chips you leave with are yours to cash in. Lose them all and your money's gone." b=(<first>.buy_in) c=store_cash
    else
        FormatText textname=descrip "You have $%c. Your buy-in gets you 100 chips.\n\nThe chips you leave with are yours to cash in. Lose them all and your money's gone." c=store_cash
    endif
    HUD_fancy_message {
    title="POKER"
    dims=(640.0, 128.0)
    brief="CARE FOR A GAME OF TEXAS HOLD 'EM?"
    descrip=<descrip>
    buttons
    no_pause
    }
    <index>=0
    begin
        FormatText checksumname=button_id "poker_table_btn_%i" i=<index>
        create_fancy_message_menu_item {
        id=<button_id>
        text=(<tables> [ <index> ].text)
        hilite_scale=1.0
        pad_choose_script=M_S_yes_no_dialog_box_callback
        pad_choose_params={ choice=<index> }
        }
        <index>=(<index> + 1)
    repeat <array_size>
    create_fancy_message_menu_item {
    id=poker_table_btn_no
    text="NOT NOW"
    hilite_scale=1.0
    pad_choose_script=M_S_yes_no_dialog_box_callback
    pad_choose_params={ choice= -1 }
    }
    poker_wait_for_choice
    return table=<choice>
endscript


script poker_too_poor
    pausegame
    FormatText textname=descrip "The buy-in is $%b and you have $%c." b=<buy_in> c=store_cash
    HUD_fancy_message {
    title="POKER"
    dims=(640.0, 128.0)
    brief="COME BACK WHEN YOU HAVE THE MONEY"
    descrip=<descrip>
    buttons
    no_pause
    }
    create_fancy_message_menu_item {
    id=poker_table_btn_no
    text="CONTINUE"
    hilite_scale=1.0
    pad_choose_script=M_S_yes_no_dialog_box_callback
    pad_choose_params={ choice= -1 }
    }
    poker_wait_for_choice
endscript


// The second half of the game's M_S_yes_no_dialog_box.
script poker_wait_for_choice
    FireEvent type=focus target=fancy_message_dialog
    begin
        root_window:getsingletag YesNoDialogDone
        if GotParam YesNoDialogDone
            break
        endif
        wait 5 gameframes
    repeat
    root_window:getsingletag M_S_yes_no_dialog_box_result
    <result>=<M_S_yes_no_dialog_box_result>
    root_window:removetags [ YesNoDialogDone M_S_yes_no_dialog_box_result ]
    return choice=<result>
endscript


script poker_leave_for_table
    DisableRestartNodes
    fadetoblack on time=0.4 alpha=1.0
    wait 0.6 seconds
    stoprendering
    spawnscriptlater noqbid poker_sit_down
endscript


// The dealer in Dodge.
script m_s_master_start_M_S_THE
    begin
        poker_block_until_buy_in ped_node=M_S_Master_TRG_Poker_Starter regular=poker_tables_dodge
        change poker_location=0
        poker_leave_for_table
    repeat
endscript


// The dealer in Empire.
script m_s_master_start_M_S_THE2
    begin
        poker_block_until_buy_in ped_node=M_S_Master_TRG_Poker_Starter02 regular=poker_tables_empire high_stakes=poker_tables_empire_100
        change poker_location=1
        poker_leave_for_table
    repeat
endscript


// The game's own script, which puts the people with side missions in place. It
// took the dealer out of Dodge after three tournaments and brought in the one in
// Empire; now both are always there.
script M_S_Master_Zone_Monitor
    UnSetGlobalFlag flag=encounter_active
    UnSetGlobalFlag flag=inside_encounter_badlands
    UnSetGlobalFlag flag=inside_encounter_canyone
    UnSetGlobalFlag flag=inside_encounter_canyonm_cesspool
    UnSetGlobalFlag flag=inside_encounter_canyonm_train
    UnSetGlobalFlag flag=inside_encounter_canyonw_e
    UnSetGlobalFlag flag=inside_encounter_canyonw_w
    UnSetGlobalFlag flag=inside_encounter_foothills_tunnel
    UnSetGlobalFlag flag=inside_encounter_foothilln_nw
    UnSetGlobalFlag flag=inside_encounter_foothilln_tunnel
    UnSetGlobalFlag flag=inside_encounter_outskirts
    UnSetGlobalFlag flag=inside_encounter_sctrails
    UnSetGlobalFlag flag=inside_encounter_seplains
    spawnscriptlater scr_setup_encounter params={ encounter_area="badlands" }
    spawnscriptlater scr_setup_encounter params={ encounter_area="canyone" }
    spawnscriptlater scr_setup_encounter params={ encounter_area="canyonm_cesspool" }
    spawnscriptlater scr_setup_encounter params={ encounter_area="canyonm_train" }
    spawnscriptlater scr_setup_encounter params={ encounter_area="canyonw_e" }
    spawnscriptlater scr_setup_encounter params={ encounter_area="canyonw_w" }
    spawnscriptlater scr_setup_encounter params={ encounter_area="foothills_tunnel" }
    spawnscriptlater scr_setup_encounter params={ encounter_area="foothilln_tunnel" }
    spawnscriptlater scr_setup_encounter params={ encounter_area="outskirts" }
    spawnscriptlater scr_setup_encounter params={ encounter_area="sctrails" }
    spawnscriptlater scr_setup_encounter params={ encounter_area="seplains" }
    SideMissionNodeFlagList=[
    nodeflag_m_s_master_ktp
    nodeflag_m_s_master_re
    nodeflag_m_s_master_sc
    nodeflag_m_s_master_pex2
    nodeflag_m_s_master_pex_starter
    nodeflag_m_s_master_the
    nodeflag_m_s_master_the2
    nodeflag_m_s_master_store
    nodeflag_m_s_master_store2
    nodeflag_m_s_master_store3
    nodeflag_m_s_master_hunting
    nodeflag_m_s_master_bounty1
    ]
    HaventHiddenSideGuys=0
    begin
        GetCurrentZoneName
        FormatText checksumname=zone_checksum "%z" z=<zone_name>
        zone_arraysize=0
        if StructureContains structure=(WWWZones.<zone_checksum>) SideMissionPeds
            GetArraySize (WWWZones.<zone_checksum>.SideMissionPeds)
            zone_arraysize=<array_size>
        endif
        if not (side_mission_zone=<zone_checksum>)
            oldzone_checksum=side_mission_zone
            oldzone_arraysize=0
            if not (side_mission_zone=none)
                if StructureContains structure=(WWWZones.<oldzone_checksum>) SideMissionPeds
                    GetArraySize (WWWZones.<oldzone_checksum>.SideMissionPeds)
                    oldzone_arraysize=<array_size>
                endif
            endif
            index=0
            if (<oldzone_arraysize> > 0)
                begin
                    ignore=0
                    old_side_mission_nodeflag=((WWWZones.<oldzone_checksum>.SideMissionPeds) [ <index> ])
                    index2=0
                    if (<zone_arraysize> > 0)
                        begin
                            new_side_mission_nodeflag=((WWWZones.<zone_checksum>.SideMissionPeds) [ <index2> ])
                            if (<old_side_mission_nodeflag>=<new_side_mission_nodeflag>)
                                ignore=1
                                break
                            endif
                            <index2>=(<index2> + 1)
                        repeat <zone_arraysize>
                    endif
                    if (<ignore>=0)
                        ChangeNodeFlag <old_side_mission_nodeflag> 0
                    endif
                    <index>=(<index> + 1)
                repeat <oldzone_arraysize>
            endif
            if not (side_mission_zone=<zone_checksum>)
                change side_mission_zone=<zone_checksum>
            endif
        endif
        index=0
        if (<zone_arraysize> > 0)
            GetMissionName
            <side_mission_peds_exist>=0
            if not StructureContains structure=(missionlinks.<mission>) no_side_mission_peds
                <side_mission_peds_exist>=1
            endif
            begin
                new_side_mission_nodeflag=((WWWZones.<zone_checksum>.SideMissionPeds) [ <index> ])
                if not StructureContains structure=M_S_Master_Nodeflag_Params <new_side_mission_nodeflag>
                    script_assert "M_S_Master_Nodeflag_Params does not contain nodeflag %n" n=<new_side_mission_nodeflag>
                endif
                <new_side_missions>=(M_S_Master_Nodeflag_Params.<new_side_mission_nodeflag>.SideMissions)
                if (showdown_activated=0)
                    <HaventHiddenSideGuys>=0
                    <nodeflag_state>=0
                    if (<side_mission_peds_exist>=1)
                        <mission_index>=0
                        GetArraySize <new_side_missions>
                        begin
                            if hero:heroinfo_ismissionunlocked mission=(<new_side_missions> [ <mission_index> ])
                                <nodeflag_state>=1
                                break
                            endif
                            <mission_index>=(<mission_index> + 1)
                        repeat <array_size>
                    endif
                    if not ((<new_side_mission_nodeflag>=nodeflag_m_s_master_the) && (<new_side_mission_nodeflag>=nodeflag_m_s_master_the2))
                        ChangeNodeFlag <new_side_mission_nodeflag> <nodeflag_state>
                    endif
                else
                    if (<HaventHiddenSideGuys>=0)
                        GetArraySize <SideMissionNodeFlagList>
                        if (<array_size>=0)
                            return
                        endif
                        <loopMax>=<array_size>
                        <count>=0
                        begin
                            <current_nodeflag>=(<SideMissionNodeFlagList> [ <count> ])
                            if GetNodeFlag <current_nodeflag>
                                ChangeNodeFlag <current_nodeflag> 0
                            endif
                            <count>=(<count> + 1)
                        repeat <loopMax>
                        <HaventHiddenSideGuys>=1
                    endif
                endif
                <index>=(<index> + 1)
            repeat <zone_arraysize>
        endif
        wait 1 second
    repeat
endscript
