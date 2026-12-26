// The original mission script with these changes:
// - The opening waited for a trigger that never fires, so it starts by itself.
// - Objectives are shown.
// - The hunter pays the $5 he promises.
// - It ends like a custom mission. The original moved on to the next campaign
//   mission.
script m_s_hb
    Hunter=M_S_HB_TRG_TRADER01
    checkpointstart <...>
    <state>=NOTHING
    COIM_PreAllocate peds=30
    begin
        GetCurrentCheckPointStageAndState <...>
        switch <stage>
            case Side_HB_Start_Mission
                switch <state>
                    case enter
                        CASE_VERIFY_ENTER state=<state> stage=<stage>
                        GreenLightMissionStart
                        kill prefix="M_S_HB_TRG_TRADER"
                        kill prefix="M_S_HB_TRG_BUFFALO"
                        Forced_create prefix="M_S_HB_box"
                        Forced_create prefix="M_S_HB_TRG_TRADER"
                        Forced_create prefix="M_S_HB_TRG_Tbuffalo"
                        Forced_create prefix="M_S_HB_TRG_horse"
                        spawnscriptlater FailIfDead params={ name=M_S_HB_TRG_TRADER01 stage=Side_HB_Start_Mission } id=TRADER01_FAILIFDEAD
                        M_S_HB_TRG_Horse01:StandIdle
                        M_S_HB_TRG_TRADER01:StandIdle
                        M_S_HB_TRG_Tbuffalo01:StandIdle
                        M_S_HB_TRG_TRADER01:SetMapArrow
                    case restart
                        CASE_VERIFY_RESTART state=<state> stage=<stage>
                    case main
                        CASE_VERIFY_MAIN state=<state> stage=<stage>
                        wait 3 seconds
                        M_S_HB_TRG_TRADER01:Autofire {
                        enemy=M_S_HB_TRG_Tbuffalo01
                        reaction_time=0.1
                        delay_between_shots=5
                        shooting_range_max=2400
                        max_hit_probability=1
                        shooting_range_min_hit_probability=1
                        target_lateral_speed_min_hit_probability=1
                        target_lateral_speed_max=1
                        reload_time=0.1
                        ammo=1000
                        }
                        BlockUntilDead deathlist=[ M_S_HB_TRG_Tbuffalo01 ]
                        M_S_HB_TRG_TRADER01:StandIdle
                        cm_objective text=str_m_s_hb_talk
                        BlockUntilGoalPed node=<Hunter> name=str_m_s_hb_3 side_mission=true
                        BlockWithSimpleCutscene {
                        start
                        targetid=<Hunter>
                        StreamAndText=M_S_HB_trader_DL_01
                        }
                        BlockWithSimpleCutscene {
                        end
                        targetid=<Hunter>
                        StreamAndText=M_S_HB_trader_DL_02
                        }
                    case exit
                        CASE_VERIFY_EXIT state=<state> stage=<stage>
                endswitch
            case Side_HB_Stage2
                switch <state>
                    case enter
                        CASE_VERIFY_ENTER state=<state> stage=<stage>
                        Forced_create prefix="M_S_HB_TRG_BUFFALO"
                        Forced_create prefix="M_S_HB_TRG_WAYPOINT"
                        Forced_create name=M_S_HB_TRG_SFX_Ghost01
                    case main
                        CASE_VERIFY_MAIN state=<state> stage=<stage>
                        M_S_HB_TRG_Buffalo01:SetMapArrow
                        Buffalo_herd_ai
                        M_S_HB_TRG_Buffalo01:obj_spawnscriptlater HB_Roam_Random
                        cm_objective text=str_m_s_hb_hunt
                        // 23 in the herd
                        BlockUntilDead survivors=11 deathlist=Buffalo_Deathlist
                        M_S_HB_TRG_TRADER01:SetMapArrow
                        cm_objective text=str_m_s_hb_0
                        BlockUntilGoalPed node=<Hunter> name=str_m_s_hb_3 side_mission=true
                        BlockWithSimpleCutscene {
                        start
                        targetid=<Hunter>
                        StreamAndText=M_S_HB_trader_DL_03
                        end }
                        add_cash amount=5
                        wait 2 seconds
                        cm_complete
                    case restart
                        CASE_VERIFY_RESTART state=<state> stage=<stage>
                    case exit
                        CASE_VERIFY_EXIT state=<state> stage=<stage>
                endswitch
            default
                CheckPointDefaultState <...>
        endswitch
    repeat
endscript


// The original, plus a map marker for the new leader so you can find the herd.
script m_s_hb_Leader_Dead_Checker
    BlockUntilDetailedEvent type=broadcast_die details={ subject=<subject> }
    printf "+++++++++++++++ BUFFALO LEADER DOWN!"
    GetArraySize Buffalo_Deathlist
    index=0
    begin
        newleader=(Buffalo_Deathlist [ <index> ])
        if ObjectExists id=<newleader>
            <newleader>:gethealth
            if (<health> > 0)
                break
            endif
        endif
        index=(<index> + 1)
    repeat <array_size>
    if (<index>=<array_size>)
        printf "NO LEADER FOUND"
        kill prefix=M_S_HB_TRG_SFX_Ghost
        return
    endif
    printf "NEW LEADER SELECTED = %L" L=<newleader>
    <newleader>:SetMapArrow
    Buffalo_herd_ai object=<newleader>
    <newleader>:obj_spawnscriptlater HB_Roam_Random params={ leader=<newleader> }
endscript
