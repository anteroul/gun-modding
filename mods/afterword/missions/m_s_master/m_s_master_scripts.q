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


// The gambler, after Colton has won everything at the table in Empire.
script afterword_debt_watch
    afterword_watch {
    after=POKER_EMPIRE_WON
    done=AFTERWORD_DEBT_DONE
    spot=(2960.0, -66.0, -2250.0)
    near=2500
    far=3500
    peds=[ afterword_debt_ped ]
    act=afterword_debt_act
    }
endscript


// The barber's brother, by the water tower in Dodge.
script afterword_rope_watch
    afterword_watch {
    done=AFTERWORD_ROPE_DONE
    spot=(51139.0, -1207.0, -10403.0)
    near=2500
    far=3500
    peds=[ afterword_rope_ped ]
    act=afterword_rope_act
    }
endscript


// The preacher, on the road below Empire.
script afterword_bell_watch
    afterword_watch {
    done=AFTERWORD_BELL_DONE
    spot=(9350.0, -290.0, -11850.0)
    near=2500
    far=3500
    peds=[ afterword_bell_ped ]
    act=afterword_bell_act
    }
endscript


// The man in the outhouse, in the yard of the old mine.
script afterword_outhouse_watch
    afterword_watch {
    done=AFTERWORD_OUTHOUSE_DONE
    spot=(22600.0, -289.0, -22200.0)
    near=2500
    far=3500
    peds=[ afterword_outhouse_ped afterword_outhouse_knock ]
    act=afterword_outhouse_act
    }
endscript


// One Eye Bill, after the end of the story.
script afterword_ned_watch
    afterword_watch {
    after=AFTERWORD_FINALE_DONE
    done=AFTERWORD_NED_DONE
    spot=(53900.0, -1195.0, -10430.0)
    near=2500
    far=3500
    peds=[ afterword_ned_ped ]
    act=afterword_ned_act
    }
endscript


// The young gun, in front of the Alhambra.
script afterword_duel_watch
    afterword_watch {
    done=AFTERWORD_DUEL_DONE
    spot=(53250.0, -1196.0, -10420.0)
    near=2500
    far=3500
    peds=[ afterword_duel_ped ]
    act=afterword_duel_act
    }
endscript


// The rancher without a horse, on the plains west of Dodge.
script afterword_horse_watch
    afterword_watch {
    done=AFTERWORD_HORSE_DONE
    spot=(36800.0, -1236.0, -9000.0)
    near=3000
    far=4000
    peds=[ afterword_horse_ped ]
    act=afterword_horse_act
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

// The gambler on his knees, from nearly as low.
afterword_debt_shot = { lockto=world pos=(3085.0, 2.0, -2300.0) quat=(-0.072947, 0.558449, -0.049387) fov=50.0 }

// In tears outside Hoodoo's, until Colton speaks to him: then he is on his knees. When he
// is turned down he is gone until Colton wins there
// again.
script afterword_debt_act
    begin
        if not IsAlive name=afterword_debt_ped
            break
        endif
        afterword_debt_cry
        <first>=1
        if getGlobalFlag flag=AFTERWORD_DEBT_MET
            <first>=0
        endif
        afterword_talk ped=afterword_debt_ped name="THE GAMBLER" met=AFTERWORD_DEBT_MET
        afterword_debt_kneel
        if (<first>=1)
            afterword_say start with=afterword_debt_ped who=afterword_debt_ped afterword_debt_shot text=str_afterword_debt_1 words=8
            afterword_say with=afterword_debt_ped who=hero text=str_afterword_debt_2 words=6
            afterword_say with=afterword_debt_ped who=afterword_debt_ped afterword_debt_shot text=str_afterword_debt_3 words=9
            afterword_say end with=afterword_debt_ped who=afterword_debt_ped afterword_debt_shot text=str_afterword_debt_4 words=10
        endif
        M_S_yes_no_dialog_box {
        title="THE GAMBLER"
        brief="GO WITH HIM TO THE LOAN SHARK?"
        descrip="The money you won from him was owed to a loan shark, and it's due today. He wants somebody beside him when he asks for more time."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_bad_debt stage=walk }
        else
            afterword_debt_cry
            UnSetGlobalFlag flag=POKER_EMPIRE_WON
            spawnscriptlater afterword_debt_leave
        endif
        break
    repeat
endscript


// Once nobody is looking.
script afterword_debt_leave
    begin
        wait 1 second
        if not IsAlive name=afterword_debt_ped
            break
        endif
        afterword_debt_ped:obj_getposition
        GetDistance objecta=hero posb=<pos>
        if (<dist_atob> > 2000)
            kill name=afterword_debt_ped
            break
        endif
    repeat
endscript


// The game has nothing for crying. This is its drunk who sits with his head on his knees.
script afterword_debt_cry
    afterword_debt_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_HangOver1 weight=1 } ] }
endscript


script afterword_debt_kneel
    afterword_debt_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=M_S_RE2_Ped_Male_Beg weight=1 } ] }
endscript


// Below the water tower, and in a hurry.
script afterword_rope_act
    begin
        if not IsAlive name=afterword_rope_ped
            break
        endif
        afterword_rope_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
        <first>=1
        if getGlobalFlag flag=AFTERWORD_ROPE_MET
            <first>=0
        endif
        afterword_talk ped=afterword_rope_ped name="THE BARBER'S BROTHER" met=AFTERWORD_ROPE_MET
        if (<first>=1)
            afterword_say start with=afterword_rope_ped who=afterword_rope_ped text=str_afterword_rope_1 words=7
            afterword_say with=afterword_rope_ped who=hero text=str_afterword_rope_2 words=2
            afterword_say with=afterword_rope_ped who=afterword_rope_ped text=str_afterword_rope_3 words=8
            afterword_say with=afterword_rope_ped who=afterword_rope_ped text=str_afterword_rope_4 words=9
            afterword_say with=afterword_rope_ped who=hero text=str_afterword_rope_5 words=6
            afterword_say end with=afterword_rope_ped who=afterword_rope_ped text=str_afterword_rope_6 words=10
        endif
        M_S_yes_no_dialog_box {
        title="THE BARBER'S BROTHER"
        brief="SAVE THE BARBER FROM THE ROPE?"
        descrip="What's left of the Red Hand think he is Colton White. You can shoot the rope from the water tower, if you're quick."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_wrong_man stage=rope }
            break
        endif
    repeat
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


// Outside the town, out of sight.
script afterword_bank_act
    begin
        if not IsAlive name=afterword_bank_ped
            break
        endif
        afterword_bank_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
        <first>=1
        if getGlobalFlag flag=AFTERWORD_BANK_MET
            <first>=0
        endif
        afterword_talk ped=afterword_bank_ped name="CHAVEZ" met=AFTERWORD_BANK_MET
        if (<first>=1)
            afterword_say start with=afterword_bank_ped who=afterword_bank_ped text=str_afterword_bank_1 words=8
            afterword_say with=afterword_bank_ped who=hero text=str_afterword_bank_2 words=3
            afterword_say with=afterword_bank_ped who=afterword_bank_ped text=str_afterword_bank_3 words=8
            afterword_say with=afterword_bank_ped who=hero text=str_afterword_bank_4 words=7
            afterword_say with=afterword_bank_ped who=afterword_bank_ped text=str_afterword_bank_5 words=9
            afterword_say with=afterword_bank_ped who=hero text=str_afterword_bank_6 words=5
            afterword_say end with=afterword_bank_ped who=afterword_bank_ped text=str_afterword_bank_7 words=8
        endif
        M_S_yes_no_dialog_box {
        title="CHAVEZ"
        brief="ROB THE EMPIRE BANK?"
        descrip="Magruder's money is still in the safe, down in the cellar. Soapy keeps the teller busy, you open it, and Chavez has the horses behind the bank."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_empire_bank stage=town }
            break
        endif
    repeat
endscript


// Chavez, by the road below Empire.
script afterword_bank_watch
    afterword_watch {
    done=AFTERWORD_BANK_DONE
    spot=(10694.8, -329.0, -4778.6)
    near=2500
    far=3500
    peds=[ afterword_bank_ped ]
    act=afterword_bank_act
    }
endscript


// Next to the only house that is left.
script afterword_bell_act
    begin
        if not IsAlive name=afterword_bell_ped
            break
        endif
        afterword_bell_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
        <first>=1
        if getGlobalFlag flag=AFTERWORD_BELL_MET
            <first>=0
        endif
        afterword_talk ped=afterword_bell_ped name="THE PREACHER" met=AFTERWORD_BELL_MET
        if (<first>=1)
            afterword_say start with=afterword_bell_ped who=afterword_bell_ped text=str_afterword_bell_1 words=9
            afterword_say with=afterword_bell_ped who=hero text=str_afterword_bell_2 words=8
            afterword_say with=afterword_bell_ped who=afterword_bell_ped text=str_afterword_bell_3 words=11
            afterword_say with=afterword_bell_ped who=hero text=str_afterword_bell_4 words=7
            afterword_say end with=afterword_bell_ped who=afterword_bell_ped text=str_afterword_bell_5 words=9
        endif
        M_S_yes_no_dialog_box {
        title="THE PREACHER"
        brief="STAY WITH HIM UNTIL DARK?"
        descrip="His bell brings raiders every evening, but he won't stop ringing it. He thinks his son can hear it."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_preachers_bell stage=first }
            break
        endif
    repeat
endscript


// The door, since he won't open it.
afterword_outhouse_shot = { lockto=world pos=(22760.0, -222.0, -22090.0) quat=(-0.010936, 0.845615, -0.017337) fov=45.0 }

// Colton in front of it, wherever he stands. A camera close to him would be in the door.
afterword_outhouse_shot_hero = { lockto=world pos=(22790.0, -205.0, -22000.0) quat=(-0.026329, 0.914648, -0.060377) fov=45.0 }

script afterword_outhouse_act
    begin
        if not IsAlive name=afterword_outhouse_ped
            break
        endif
        afterword_outhouse_ped:StandIdle
        blockuntiltalktoped pedname="THE OUTHOUSE" nodename=afterword_outhouse_knock MissionType=side
        <first>=1
        if getGlobalFlag flag=AFTERWORD_OUTHOUSE_MET
            <first>=0
        endif
        SetGlobalFlag flag=AFTERWORD_OUTHOUSE_MET
        if (<first>=1)
            afterword_say start with=afterword_outhouse_ped who=afterword_outhouse_ped afterword_outhouse_shot text=str_afterword_outhouse_1 words=6
            afterword_say with=afterword_outhouse_ped who=hero afterword_outhouse_shot_hero text=str_afterword_outhouse_2 words=1
            afterword_say with=afterword_outhouse_ped who=afterword_outhouse_ped afterword_outhouse_shot text=str_afterword_outhouse_3 words=9
            afterword_say with=afterword_outhouse_ped who=hero afterword_outhouse_shot_hero text=str_afterword_outhouse_4 words=3
            afterword_say with=afterword_outhouse_ped who=afterword_outhouse_ped afterword_outhouse_shot text=str_afterword_outhouse_5 words=10
            afterword_say end with=afterword_outhouse_ped who=afterword_outhouse_ped afterword_outhouse_shot text=str_afterword_outhouse_6 words=9
        endif
        M_S_yes_no_dialog_box {
        title="OCCUPIED"
        brief="KEEP HIS CUSTOMERS OFF HIM?"
        descrip="Jasper Finch sold maps to gold that isn't there. The men who bought them will be back any minute, with an axe."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_outhouse stage=first }
            break
        endif
    repeat
endscript


// He drank here with Ned.
script afterword_ned_act
    begin
        if not IsAlive name=afterword_ned_ped
            break
        endif
        afterword_ned_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
        <first>=1
        if getGlobalFlag flag=AFTERWORD_NED_MET
            <first>=0
        endif
        afterword_talk ped=afterword_ned_ped name="ONE EYE BILL" met=AFTERWORD_NED_MET
        if (<first>=1)
            afterword_say start with=afterword_ned_ped who=afterword_ned_ped text=str_afterword_ned_1 words=8
            afterword_say with=afterword_ned_ped who=hero text=str_afterword_ned_2 words=9
            afterword_say with=afterword_ned_ped who=afterword_ned_ped text=str_afterword_ned_3 words=10
            afterword_say with=afterword_ned_ped who=afterword_ned_ped text=str_afterword_ned_4 words=12
            afterword_say with=afterword_ned_ped who=hero text=str_afterword_ned_5 words=3
            afterword_say end with=afterword_ned_ped who=afterword_ned_ped text=str_afterword_ned_6 words=8
        endif
        M_S_yes_no_dialog_box {
        title="ONE EYE BILL"
        brief="TAKE HIM TO THE MORNING STAR?"
        descrip="He wants to pay a debt where Ned died: a bottle he owed him."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_neds_bottle stage=visit }
            break
        endif
    repeat
endscript


// In front of the Alhambra, waiting for somebody famous.
script afterword_duel_act
    begin
        if not IsAlive name=afterword_duel_ped
            break
        endif
        afterword_duel_ped:StandIdle
        <first>=1
        if getGlobalFlag flag=AFTERWORD_DUEL_MET
            <first>=0
        endif
        afterword_talk ped=afterword_duel_ped name="THE YOUNG GUN" met=AFTERWORD_DUEL_MET
        afterword_duel_ped:StandIdle
        if (<first>=1)
            afterword_say start with=afterword_duel_ped who=afterword_duel_ped text=str_afterword_duel_1 words=7
            afterword_say with=afterword_duel_ped who=hero text=str_afterword_duel_2 words=2
            afterword_say end with=afterword_duel_ped who=afterword_duel_ped text=str_afterword_duel_3 words=8
        endif
        M_S_yes_no_dialog_box {
        title="THE YOUNG GUN"
        brief="FIGHT A DUEL WITH HIM?"
        descrip="He came to Dodge to find out who is faster, and he didn't come alone. Wait for the bell, then draw. There's $30 for whoever is left standing."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_fastest_gun stage=first }
            break
        endif
    repeat
endscript


// On foot by the road, where he last saw his horse.
script afterword_horse_act
    begin
        if not IsAlive name=afterword_horse_ped
            break
        endif
        afterword_horse_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_Cheer02 weight=1 } ] }
        <first>=1
        if getGlobalFlag flag=AFTERWORD_HORSE_MET
            <first>=0
        endif
        afterword_talk ped=afterword_horse_ped name="THE RANCHER" met=AFTERWORD_HORSE_MET
        afterword_horse_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
        if (<first>=1)
            afterword_say start with=afterword_horse_ped who=afterword_horse_ped text=str_afterword_horse_1 words=6
            afterword_say with=afterword_horse_ped who=afterword_horse_ped text=str_afterword_horse_2 words=10
            afterword_say with=afterword_horse_ped who=hero text=str_afterword_horse_3 words=4
            afterword_say end with=afterword_horse_ped who=afterword_horse_ped text=str_afterword_horse_4 words=8
        endif
        M_S_yes_no_dialog_box {
        title="THE RANCHER"
        brief="GO AFTER THE HORSE THIEF?"
        descrip="A stranger rode off on his mare while he was getting water. There's $10 in it for whoever brings her back, alive."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_horse_thief stage=chase }
            break
        endif
    repeat
endscript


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
        descrip="The Kragen boys robbed the mail and left him for dead. There's $20 in it for the man who climbs up there and kills Joe Kragen. Hardly a horse can make it."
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


// Many Wounds and Fights-at-Dawn at the Apache village, once Colton has cleared his name.
afterword_stand_shot_mw = { lockto=world pos=(38615.0, -648.0, -16790.0) quat=(-0.051156, -0.153212, 0.007942) fov=45.0 }
afterword_stand_shot_fad = { lockto=world pos=(38775.0, -648.0, -16755.0) quat=(-0.054169, 0.138494, -0.007587) fov=45.0 }
afterword_stand_shot_both = { lockto=world pos=(38560.0, -620.0, -16880.0) quat=(-0.081935, -0.278568, 0.023859) fov=50.0 }


script afterword_stand_watch
    afterword_watch {
    after=AFTERWORD_NAME_DONE
    done=AFTERWORD_STAND_DONE
    spot=(38650.0, -713.0, -16680.0)
    near=2500
    far=3500
    peds=[ afterword_stand_ped afterword_stand_fad ]
    act=afterword_stand_act
    }
endscript


script afterword_stand_act
    afterword_stand_ped:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_Idle weight=1 } ] }
    afterword_stand_fad:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_Idle weight=1 } ] }
    begin
        if not IsAlive name=afterword_stand_ped
            break
        endif
        BlockUntilGoalPed name="MANY WOUNDS" node=afterword_stand_ped side_mission=true
        // Only the first time.
        if not getGlobalFlag flag=AFTERWORD_STAND_MET
            afterword_say start with=afterword_stand_ped who=afterword_stand_ped afterword_stand_shot_mw text=str_afterword_stand_1 words=7
            afterword_say with=afterword_stand_ped who=afterword_stand_ped afterword_stand_shot_mw text=str_afterword_stand_2 words=10
            afterword_say with=afterword_stand_ped who=hero text=str_afterword_stand_3 words=5
            afterword_say with=afterword_stand_ped who=afterword_stand_ped afterword_stand_shot_mw text=str_afterword_stand_4 words=9
            afterword_say with=afterword_stand_ped who=afterword_stand_fad afterword_stand_shot_fad text=str_afterword_stand_5 words=10
            afterword_say end with=afterword_stand_ped who=afterword_stand_ped afterword_stand_shot_both text=str_afterword_stand_6 words=8
            SetGlobalFlag flag=AFTERWORD_STAND_MET
        endif
        M_S_yes_no_dialog_box {
        title="MANY WOUNDS"
        brief="GO AFTER HOLLOWAY?"
        descrip="Captain Holloway has made camp where the railroad forks north of Empire. He has a Gatling gun on a wagon, but both tribes ride with you."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_last_stand stage=assault }
            break
        endif
    repeat
endscript


// The bounty board in Dodge, after Holloway's Crusade: a poster of Colton himself.
script afterword_name_watch
    afterword_watch {
    after=AFTERWORD_FORT_DONE
    done=AFTERWORD_NAME_DONE
    spot=(54812.0, -1187.0, -9343.0)
    near=3500
    far=4500
    peds=[ afterword_name_poster m_s_master_WantedPosterMesh_Bounty_SpecialGuy01 ]
    act=afterword_name_act
    }
endscript


script afterword_name_act
    begin
        blockuntiltalktoped pedname="WANTED POSTER" nodename=afterword_name_poster Wanted_poster MissionType=side
        M_S_yes_no_dialog_box {
        title="WANTED: COLTON WHITE"
        brief="RIDE TO HECHT RANCH?"
        descrip="For robbery, arson and murder. Last seen riding for Hecht Ranch. Dead: $500. Alive: not interested."
        }
        if (<M_S_yes_no_dialog_box_result>=yes)
            spawnscriptlater noqbid afterword_enter params={ mission=m_in_your_name stage=hunt }
            break
        endif
    repeat
endscript


// The challenge board in the town square of Empire. It stays: what's on it is for playing
// again and again.
afterword_challenges = [
    { mission=afterword_bears stage=hunt text="BEARS" }
    { mission=afterword_hollister stage=run text="HOLLISTER" }
    { mission=afterword_showdown stage=street text="SHOWDOWN" }
]

script afterword_board_watch
    afterword_watch {
    spot=(3700.0, -83.0, -2196.0)
    near=2500
    far=3500
    peds=[ afterword_board_read ]
    act=afterword_board_act
    }
endscript


script afterword_board_act
    begin
        blockuntiltalktoped pedname="CHALLENGE BOARD" nodename=afterword_board_read Wanted_poster MissionType=side
        SetGlobalFlag flag=AFTERWORD_BOARD_MET
        afterword_board_choose
        if not (<choice> < 0)
            <it>=(afterword_challenges [ <choice> ])
            spawnscriptlater noqbid afterword_enter params={ mission=(<it>.mission) stage=(<it>.stage) }
            break
        endif
    repeat
endscript


// Returns choice, the index of a challenge, or -1.
script afterword_board_choose
    pausegame
    afterword_board_line mission=afterword_bears what="Bears"
    <bears>=<line>
    afterword_board_line mission=afterword_hollister what="Hollister"
    <hollister>=<line>
    afterword_board_line mission=afterword_showdown what="Showdown"
    FormatText textname=descrip "%b\n%h\n%s" b=<bears> h=<hollister> s=<line>
    HUD_fancy_message {
    title="CHALLENGE BOARD"
    dims=(640.0, 128.0)
    brief="WHICH ONE WILL IT BE?"
    descrip=<descrip>
    buttons
    no_pause
    }
    GetArraySize afterword_challenges
    <index>=0
    begin
        FormatText checksumname=button_id "afterword_board_btn_%i" i=<index>
        create_fancy_message_menu_item {
        id=<button_id>
        text=(afterword_challenges [ <index> ].text)
        hilite_scale=1.0
        pad_choose_script=M_S_yes_no_dialog_box_callback
        pad_choose_params={ choice=<index> }
        }
        <index>=(<index> + 1)
    repeat <array_size>
    create_fancy_message_menu_item {
    id=afterword_board_btn_no
    text="NOT NOW"
    hilite_scale=1.0
    pad_choose_script=M_S_yes_no_dialog_box_callback
    pad_choose_params={ choice= -1 }
    }
    poker_wait_for_choice
    return choice=<choice>
endscript


// What the prize is for until it's won, and the best score.
script afterword_board_line
    <link>=(missionlinks.<mission>)
    <done>=(<link>.done)
    <prize>=1
    if getGlobalFlag flag=<done>
        <prize>=0
    endif
    if not StructureContains structure=<link> best
        if (<prize>=1)
            FormatText textname=line "%w: $25 to run the Red Hand out of Dodge." w=<what>
        else
            FormatText textname=line "%w: done." w=<what>
        endif
        return line=<line>
    endif
    afterword_best_get first=(<link>.best)
    if (<prize>=1)
        FormatText textname=line "%w: $25 for %t in five minutes. Your best: %b." w=<what> t=(<link>.target) b=<best>
    else
        FormatText textname=line "%w: your best in five minutes is %b." w=<what> b=<best>
    endif
    return line=<line>
endscript
