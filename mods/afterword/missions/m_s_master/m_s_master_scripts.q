// A stranger is out there while Colton is near: created closer than near, gone
// again past far. There's nothing on the map until they have met.
script afterword_watch
    <here>=0
    GetArraySize <peds>
    begin
        wait 1 second
        if afterword_open <...>
            hero:obj_getposition
            GetDistance posa=<pos> posb=<spot>
            if (<here>=0)
                if (<dist_atob> < <near>)
                    <here>=1
                    <index>=0
                    begin
                        Forced_create name=(<peds> [ <index> ])
                        <index>=(<index> + 1)
                    repeat <array_size>
                    wait 1 gameframe
                    spawnscriptlater <act>
                endif
            else
                if (<dist_atob> > <far>)
                    <here>=0
                    killspawnedscript name=<act>
                    <index>=0
                    begin
                        kill name=(<peds> [ <index> ])
                        <index>=(<index> + 1)
                    repeat <array_size>
                endif
            endif
        endif
    repeat
endscript


// Near enough to hear his shots.
script afterword_hunter_watch
    afterword_watch {
    done=AFTERWORD_HUNTER_DONE
    spot=(29578.0, -1362.0, -10631.0)
    near=5000
    far=7000
    peds=[ afterword_hunter_ped afterword_hunter_buffalo ]
    act=afterword_hunter_act
    }
endscript


// The old man at the water trough of Hecht Ranch.
script afterword_bottles_watch
    afterword_watch {
    done=AFTERWORD_BOTTLES_DONE
    spot=(28000.0, -355.0, -860.0)
    near=3000
    far=4000
    peds=[
        afterword_bottles_ped
        afterword_bottles_bottle_01 afterword_bottles_bottle_02 afterword_bottles_bottle_03
        afterword_bottles_bottle_04 afterword_bottles_bottle_05 afterword_bottles_bottle_06
        afterword_bottles_bottle_07 afterword_bottles_bottle_08 afterword_bottles_bottle_09
        afterword_bottles_bottle_10
    ]
    act=afterword_bottles_act
    }
endscript


// The mail rider, on the ground below the mountain the Kragen boys hold.
script afterword_kragen_watch
    afterword_watch {
    done=AFTERWORD_KRAGEN_DONE
    spot=(14480.0, -133.0, -16180.0)
    near=3000
    far=4000
    peds=[ afterword_kragen_ped ]
    act=afterword_kragen_act
    }
endscript


// The conductor is only there for the look of it.
script afterword_conductor_watch
    afterword_watch {
    spot=(49977.0, -1201.0, -9500.0)
    near=2500
    far=3500
    peds=[ afterword_conductor ]
    act=afterword_conductor_act
    }
endscript


// Fights-at-Dawn, in the yard of the fort.
script afterword_fort_watch
    afterword_watch {
    done=AFTERWORD_FORT_DONE
    after=AFTERWORD_TRAIN_DONE
    spot=(46230.0, -447.0, -28760.0)
    near=2500
    far=3500
    peds=[ afterword_fort_ped ]
    act=afterword_fort_act
    }
endscript


script afterword_conductor_act
    afterword_conductor:StandIdle
endscript


// Pat Denton is back in front of his office in Dodge. The game takes him away once
// Colton has done all his work as a deputy, so before that there would be two of him:
// that takes afterword_needs_100=0.
script afterword_denton_watch
    afterword_watch {
    spot=(52050.0, -1202.0, -8868.0)
    near=3000
    far=4000
    peds=[ afterword_denton ]
    act=afterword_denton_act
    }
endscript


script afterword_denton_act
    afterword_denton:StandIdle
    if afterword_open done=AFTERWORD_TRAIN_DONE
        afterword_train_act
        return
    endif
    if afterword_open done=AFTERWORD_FORT_MET after=AFTERWORD_TRAIN_DONE
        afterword_news_act
    endif
endscript


script afterword_train_act
    begin
        BlockUntilGoalPed name="PAT DENTON" node=afterword_denton side_mission=true
        // Only the first time.
        if not getGlobalFlag flag=AFTERWORD_TRAIN_MET
            afterword_say start who=afterword_denton text=str_afterword_train_1 words=8
            afterword_say who=afterword_denton text=str_afterword_train_2 words=9
            afterword_say who=hero text=str_afterword_train_3 words=6
            afterword_say end who=afterword_denton text=str_afterword_train_4 words=7
            SetGlobalFlag flag=AFTERWORD_TRAIN_MET
        endif
        M_S_yes_no_dialog_box {
        title="PAT DENTON"
        brief="BOARD THE NIGHT TRAIN?"
        descrip="The railroad is finished, and tonight Magruder's last gold leaves on it for Empire. So do the last of his men."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_night_train stage=ride }
            break
        endif
    repeat
endscript


// No mission this time, only a warning. It puts the fort on the map.
script afterword_news_act
    BlockUntilGoalPed name="PAT DENTON" node=afterword_denton side_mission=true
    afterword_say start who=afterword_denton text=str_afterword_news_1 words=9
    afterword_say who=afterword_denton text=str_afterword_news_2 words=7
    afterword_say who=hero text=str_afterword_news_3 words=5
    afterword_say who=afterword_denton text=str_afterword_news_4 words=8
    afterword_say who=afterword_denton text=str_afterword_news_5 words=9
    afterword_say who=afterword_denton text=str_afterword_news_6 words=10
    afterword_say end who=hero text=str_afterword_news_7 words=8
    SetGlobalFlag flag=AFTERWORD_FORT_MET
endscript


script afterword_fort_act
    // His own idle is a crouch, ready to fight.
    afterword_fort_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_Idle weight=1 } ] }
    begin
        if not IsAlive name=afterword_fort_ped
            break
        endif
        afterword_talk ped=afterword_fort_ped name="FIGHTS AT DAWN" met=AFTERWORD_FORT_MET
        M_S_yes_no_dialog_box {
        title="FIGHTS AT DAWN"
        brief="DEFEND THE FORT?"
        descrip="Soldiers are gathering across the river, with horses and many boats. Their captain has sworn to kill Colton White, and to leave no one in this fort alive."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_holloway stage=orders }
            break
        endif
    repeat
endscript


// One line of Colton's talk with someone, with the camera on who, for long enough to
// read its words. The other one would stand in front of the camera.
script afterword_say with=afterword_denton
    if (<who>=hero)
        <with>:hide
        hero:unhide
    else
        hero:hide
        <with>:unhide
    endif
    BlockWithSimpleCutscene {
        <...>
        frames=(60 + 24 * <words>)
        targetid=<who>
        StreamAndText=<text>
        always_show_text
        dont_wait_for_stream
        donthideplayer
    }
    if GotParam end
        <with>:unhide
        hero:unhide
    endif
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


// He shoots into the water now and then. The bottles are quite safe.
script afterword_bottles_act
    begin
        if not IsAlive name=afterword_bottles_ped
            break
        endif
        killspawnedscript name=afterword_bottles_shoot
        spawnscriptlater afterword_bottles_shoot
        afterword_talk ped=afterword_bottles_ped name="THE BOTTLE SHOOTER" met=AFTERWORD_BOTTLES_MET
        killspawnedscript name=afterword_bottles_shoot
        afterword_bottles_idle
        M_S_yes_no_dialog_box {
        title="THE BOTTLE SHOOTER"
        brief="SHOOT BOTTLES FOR $5?"
        descrip="He smells of whiskey and can hardly stand. He bets $5 that he can still shoot more bottles off that trough than you."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_bottles stage=first }
            break
        endif
    repeat
endscript


// The game's own camera would look over someone who lies down.
afterword_kragen_shot = {
    lockto = world
    pos = (14420.0, -70.0, -16120.0)
    quat = (-0.103879, -0.889190, 0.250786)
    fov = 50
}

// Shot in the belly, and lying there until someone comes by.
script afterword_kragen_act
    begin
        if not IsAlive name=afterword_kragen_ped
            break
        endif
        afterword_kragen_lie
        <first>=1
        if getGlobalFlag flag=AFTERWORD_KRAGEN_MET
            <first>=0
        endif
        afterword_talk ped=afterword_kragen_ped name="THE MAIL RIDER" met=AFTERWORD_KRAGEN_MET
        afterword_kragen_lie
        if (<first>=1)
            afterword_say start with=afterword_kragen_ped who=afterword_kragen_ped afterword_kragen_shot text=str_afterword_kragen_1 words=8
            afterword_say with=afterword_kragen_ped who=afterword_kragen_ped afterword_kragen_shot text=str_afterword_kragen_2 words=9
            afterword_say with=afterword_kragen_ped who=hero text=str_afterword_kragen_3 words=5
            afterword_say with=afterword_kragen_ped who=afterword_kragen_ped afterword_kragen_shot text=str_afterword_kragen_4 words=9
            afterword_say with=afterword_kragen_ped who=afterword_kragen_ped afterword_kragen_shot text=str_afterword_kragen_5 words=7
            afterword_say with=afterword_kragen_ped who=hero text=str_afterword_kragen_6 words=6
            afterword_say end with=afterword_kragen_ped who=afterword_kragen_ped afterword_kragen_shot text=str_afterword_kragen_7 words=9
        endif
        M_S_yes_no_dialog_box {
        title="THE MAIL RIDER"
        brief="GO AFTER JOE KRAGEN?"
        descrip="The Kragen boys robbed the mail and left him for dead. There's $20 in it for the man who climbs up there and kills Joe Kragen. No horse can make it."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=afterword_kragen stage=trail }
            break
        endif
    repeat
endscript


script afterword_kragen_lie
    afterword_kragen_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Incap_D_Idle weight=1 } ] }
endscript


script afterword_bottles_shoot
    begin
        if not IsAlive name=afterword_bottles_ped
            break
        endif
        afterword_bottles_ped:AI_GiveOrder name=behavior_stand
        afterword_bottles_ped:shoot enemy_node=afterword_bottles_aim_03
        wait 2 seconds
        if not IsAlive name=afterword_bottles_ped
            break
        endif
        afterword_bottles_idle
        wait 5 seconds
    repeat
endscript


script afterword_bottles_idle
    afterword_bottles_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_Drunk_Idle weight=1 } ] }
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


// The gunsmith stands outside his shop in Dodge, across from the general store.
script gun_store_watch
    afterword_watch {
    spot=(52487.0, -1202.0, -8920.0)
    near=3500
    far=4500
    peds=[ gun_store_ped ]
    act=gun_store_act
    }
endscript


// The store menu is a side mission too, the general store's.
script gun_store_act
    gun_store_ped:StandIdle
    BlockUntilGoalPed name="THE GUNSMITH" node=gun_store_ped side_mission=true starts_side_mission_type=store
    BlockWithSimpleCutscene start targetid=gun_store_ped StreamAndText=M_S_Master_TownShop_alt2 end
    change WhichStore=3
    spawnscriptlater noqbid afterword_enter params={ mission=m_s_store1 stage=Side_STORE1_Start_Mission }
endscript


// In front of the jail.
script afterword_shine_act
    begin
        if not IsAlive name=afterword_shine_ped
            break
        endif
        afterword_shine_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
        <first>=1
        if getGlobalFlag flag=AFTERWORD_SHINE_MET
            <first>=0
        endif
        afterword_talk ped=afterword_shine_ped name="FEDERAL MARSHAL" met=AFTERWORD_SHINE_MET
        if (<first>=1)
            afterword_say start with=afterword_shine_ped who=afterword_shine_ped text=str_afterword_shine_1 words=7
            afterword_say with=afterword_shine_ped who=hero text=str_afterword_shine_2 words=5
            afterword_say with=afterword_shine_ped who=afterword_shine_ped text=str_afterword_shine_3 words=11
            afterword_say with=afterword_shine_ped who=afterword_shine_ped text=str_afterword_shine_4 words=9
            afterword_say with=afterword_shine_ped who=afterword_shine_ped text=str_afterword_shine_5 words=9
            afterword_say with=afterword_shine_ped who=hero text=str_afterword_shine_6 words=6
            afterword_say with=afterword_shine_ped who=afterword_shine_ped text=str_afterword_shine_7 words=14
            afterword_say end with=afterword_shine_ped who=afterword_shine_ped text=str_afterword_shine_8 words=10
        endif
        M_S_yes_no_dialog_box {
        title="FEDERAL MARSHAL"
        brief="CRUSH THE MOONSHINERS?"
        descrip="Drag the seller to the jail, make him talk, and burn all five stills. It's a long ride."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_moonshine stage=arrest }
            break
        endif
    repeat
endscript


// The marshal, at the jail in Empire.
script afterword_shine_watch
    afterword_watch {
    done=AFTERWORD_SHINE_DONE
    spot=(6560.0, -156.0, -2230.0)
    near=2500
    far=3500
    peds=[ afterword_shine_ped ]
    act=afterword_shine_act
    }
endscript
