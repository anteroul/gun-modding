// Showdown in Dodge: three waves down Main Street. Dying restarts the
// current wave.
showdown_wave1 = [ m_test_trg_w1_01 m_test_trg_w1_02 m_test_trg_w1_03 m_test_trg_w1_04 ]
showdown_wave2 = [ m_test_trg_w2_01 m_test_trg_w2_02 m_test_trg_w2_03 m_test_trg_w2_04 m_test_trg_w2_05 ]
showdown_wave3 = [ m_test_trg_w3_boss m_test_trg_w3_01 m_test_trg_w3_02 ]
M_TEST_Checkpoints = {
    showdown_street = {
        checkpoint
        text = str_m_test_0
        restartnode = m_test_trg_start
        zone = "z_dodge"
    }
    showdown_flank = {
        checkpoint
        text = str_m_test_1
        restartnode = m_test_trg_start
        zone = "z_dodge"
    }
    showdown_leader = {
        checkpoint
        text = str_m_test_2
        restartnode = m_test_trg_start
        zone = "z_dodge"
    }
}

script m_test_INIT #{ stage=showdown_street restart_stage=showdown_street }
    ClearAllMissionFlags
    CheckPointInit array=M_TEST_Checkpoints stage=<stage>
    spawnscriptlater m_Test_MAIN params={ restart_stage=<restart_stage> }
endscript


script m_test_DEINIT
    killspawnedscript #{ id=showdown_arrows }
endscript


script m_Test_MAIN
    checkpointstart <...>
    <state>=NOTHING
    COIM_PreAllocate peds=30
    begin
        GetCurrentCheckPointStageAndState <...>
        switch <stage>
            case showdown_street
                switch <state>
                    case enter
                        CASE_VERIFY_ENTER state=<state> stage=<stage>
                    case restart
                        CASE_VERIFY_RESTART state=<state> stage=<stage>
                    case main
                        CASE_VERIFY_MAIN state=<state> stage=<stage>
                        showdown_bat
                        spawnscriptlater HUD_objective_next params={ next_obj_msg=str_m_test_3 time=4 }
                        showdown_wave peds=showdown_wave1
                    case exit
                        CASE_VERIFY_EXIT state=<state> stage=<stage>
                endswitch
            case showdown_flank
                switch <state>
                    case enter
                        CASE_VERIFY_ENTER state=<state> stage=<stage>
                    case restart
                        CASE_VERIFY_RESTART state=<state> stage=<stage>
                    case main
                        CASE_VERIFY_MAIN state=<state> stage=<stage>
                        showdown_bat
                        spawnscriptlater HUD_objective_next params={ next_obj_msg=str_m_test_4 time=4 }
                        showdown_wave peds=showdown_wave2
                    case exit
                        CASE_VERIFY_EXIT state=<state> stage=<stage>
                endswitch
            case showdown_leader
                switch <state>
                    case enter
                        CASE_VERIFY_ENTER state=<state> stage=<stage>
                    case restart
                        CASE_VERIFY_RESTART state=<state> stage=<stage>
                    case main
                        CASE_VERIFY_MAIN state=<state> stage=<stage>
                        showdown_bat
                        spawnscriptlater HUD_objective_next params={ next_obj_msg=str_m_test_5 time=4 }
                        showdown_wave peds=showdown_wave3 leader=m_test_trg_w3_boss
                        spawnscriptlater noqbid custom_mission_complete
                        block
                    case exit
                        CASE_VERIFY_EXIT state=<state> stage=<stage>
                endswitch
            default
                CheckPointDefaultState <...>
        endswitch
    repeat
endscript


// Denton fights alongside you and can't be killed.
script showdown_bat
    if not IsAlive name=m_test_trg_bat
        Forced_create name=m_test_trg_bat
        wait 1 gameframe
        m_test_trg_bat:aiinfo_setinvincible
        m_test_trg_bat:AI_GiveOrder name=Style_Balanced
    endif
endscript


// Create everyone in peds, send them after the hero, and wait until all of
// them are dead. leader, if given, takes a lot more punishment.
script showdown_wave
    GetArraySize <peds>
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        Forced_create name=<ped>
        <index>=(<index> + 1)
    repeat <array_size>
    wait 1 gameframe
    if GotParam leader
        <leader>:aiinfo_sethealth 800
    endif
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        if IsAlive name=<ped>
            <ped>:AI_GiveOrder name=Style_Aggressive params={ threats=[ { name=hero init_danger=200 min_danger=20 } ] }
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    killspawnedscript id=showdown_arrows
    spawnscriptlater SetMapArrowGroup params={ group=<peds> } id=showdown_arrows
    BlockUntilDead deathlist=<peds>
endscript
