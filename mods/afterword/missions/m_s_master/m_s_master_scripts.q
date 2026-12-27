// The hunter is in the Badlands while Colton is near enough to hear his shots.
// There's nothing on the map until they have met.
script afterword_hunter_watch
    <here>=0
    begin
        wait 1 second
        if afterword_open done=AFTERWORD_HUNTER_DONE
            hero:obj_getposition
            GetDistance posa=<pos> posb=(29578.0, -1362.0, -10631.0)
            if (<here>=0)
                if (<dist_atob> < 5000)
                    <here>=1
                    Forced_create name=afterword_hunter_ped
                    Forced_create name=afterword_hunter_buffalo
                    wait 1 gameframe
                    spawnscriptlater afterword_hunter_act
                endif
            else
                if (<dist_atob> > 7000)
                    <here>=0
                    killspawnedscript name=afterword_hunter_act
                    kill name=afterword_hunter_ped
                    kill name=afterword_hunter_buffalo
                endif
            endif
        endif
    repeat
endscript


// He shoots at a buffalo until someone talks to him. It can't die: he does hit
// it now and then, and then there would be no shots to hear.
script afterword_hunter_act
    afterword_hunter_buffalo:StandIdle
    afterword_hunter_buffalo:aiinfo_setinvincible
    afterword_hunter_ped:Autofire {
    enemy=afterword_hunter_buffalo
    reaction_time=0.1
    delay_between_shots=4
    shooting_range_max=2400
    max_hit_probability=0
    shooting_range_min_hit_probability=0
    target_lateral_speed_min_hit_probability=0
    target_lateral_speed_max=1
    reload_time=0.1
    ammo=1000
    }
    begin
        if not IsAlive name=afterword_hunter_ped
            break
        endif
        afterword_talk ped=afterword_hunter_ped name="THE HUNTER" met=AFTERWORD_HUNTER_MET
        M_S_yes_no_dialog_box {
        title="THE HUNTER"
        brief="HELP HIM HUNT BUFFALO?"
        descrip="He's been shooting all morning and can't bring one down. He'll pay $5 to see 12 of them dead."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=afterword_hunter stage=Side_HB_Start_Mission }
            break
        endif
    repeat
endscript


// Wait until Colton talks to a stranger. Someone he has met has a dot on the
// radar, like everybody else with a side mission. Someone he hasn't doesn't.
script afterword_talk
    if getGlobalFlag flag=<met>
        BlockUntilGoalPed name=<name> node=<ped> side_mission=true
        return
    endif
    <ped>:Ai_EnableGoalAgent
    <ped>:agent_getfactionset
    <ped>:agent_initfactions faction_set=faction_BlockUntilGoalPed
    blockuntiltalktoped pedname=<name> nodename=<ped> MissionType=side
    <ped>:agent_initfactions faction_set=<faction_set>
    <ped>:Ai_DisableGoalAgent
    <ped>:locator_setfootprint footprint=footprint_human_no_push
    SetGlobalFlag flag=<met>
endscript
