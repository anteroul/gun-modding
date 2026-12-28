// Bottle Shooter: ten bottles, and most of them wins. The old man loses the first round
// on purpose. Then he wants a second one for more, and turns out to be sober.
m_bottles_checkpoints = {
    first = {
        checkpoint
        text = str_m_bottles_first
        restartnode = m_bottles_start
        zone = "z_ranch"
        run = bottles_first
    }
    second = {
        checkpoint
        text = str_m_bottles_second
        restartnode = m_bottles_start
        zone = "z_ranch"
        run = bottles_second
    }
}

// How often he hits, in percent of his shots, and the seconds between them.
bottles_drunk = { hits=15 pause=2.0 anim=Ped_Male_Drunk_Idle }
bottles_sober = { hits=65 pause=1.0 anim=Ped_Male_Idle }

// Colton's shots count from behind this line. The trough is at x 27590.
bottles_line = 27880.0

bottles_all = [
    m_bottles_bottle_01 m_bottles_bottle_02 m_bottles_bottle_03 m_bottles_bottle_04
    m_bottles_bottle_05 m_bottles_bottle_06 m_bottles_bottle_07 m_bottles_bottle_08
    m_bottles_bottle_09 m_bottles_bottle_10
]
bottles_aims = [
    m_bottles_aim_01 m_bottles_aim_02 m_bottles_aim_03 m_bottles_aim_04
    m_bottles_aim_05 m_bottles_aim_06 m_bottles_aim_07 m_bottles_aim_08
    m_bottles_aim_09 m_bottles_aim_10
]

script m_bottles_DEINIT
    custom_mission_deinit
    bottles_clean_up
    EndMusicTrack
endscript


script bottles_clean_up
    killspawnedscript id=bottles_scripts
    killspawnedscript id=bottles_man
    killspawnedscript id=bottles_listener
    if ScreenElementExists id=bottles_hud
        DestroyScreenElement id=bottles_hud
    endif
endscript


script bottles_first
    change afterword_bottles_won_twice=0
    bottles_ready how=bottles_drunk
    bottles_say start who=m_bottles_man text=str_m_bottles_say_1 words=9
    bottles_say who=hero text=str_m_bottles_say_2 words=4
    bottles_say end who=m_bottles_man text=str_m_bottles_say_3 words=7
    bottles_play how=bottles_drunk
    bottles_say start who=m_bottles_man text=str_m_bottles_say_4 words=7
    bottles_say end who=m_bottles_man text=str_m_bottles_say_5 words=7
    bottles_ask
    if (<answer>=no)
        bottles_say start end who=m_bottles_man text=str_m_bottles_say_10 words=8
        cm_complete
    endif
endscript


// M_S_yes_no_dialog_box belongs to free roam and isn't there in a mission.
script bottles_ask
    pausegame
    HUD_fancy_message {
    title="THE BOTTLE SHOOTER"
    dims=(640.0, 128.0)
    brief="ONE MORE ROUND FOR $10?"
    descrip="You can also take your $5 and go."
    buttons
    no_pause
    }
    create_fancy_message_menu_item {
    id=bottles_yes
    text="YES"
    hilite_scale= -0.6
    pad_choose_script=bottles_answer
    pad_choose_params={ choice=yes }
    }
    create_fancy_message_menu_item {
    id=bottles_no
    text="NO"
    hilite_scale= -1.0
    pad_choose_script=bottles_answer
    pad_choose_params={ choice=no }
    }
    FireEvent type=focus target=fancy_message_dialog
    begin
        root_window:getsingletag bottles_choice
        if GotParam bottles_choice
            break
        endif
        wait 5 gameframes
    repeat
    root_window:removetags [ bottles_choice ]
    return answer=<bottles_choice>
endscript


script bottles_answer
    HUD_close_fancy_message
    root_window:settags bottles_choice=<choice>
endscript


script bottles_second
    bottles_ready how=bottles_sober
    bottles_say start who=m_bottles_man text=str_m_bottles_say_6 words=8
    bottles_say who=hero text=str_m_bottles_say_7 words=3
    bottles_say end who=m_bottles_man text=str_m_bottles_say_8 words=3
    bottles_play how=bottles_sober
    bottles_say start end who=m_bottles_man text=str_m_bottles_say_9 words=7
    change afterword_bottles_won_twice=1
    cm_complete
endscript


// Behind black: everyone in place, and ten whole bottles.
script bottles_ready
    fadetoblack on time=0 alpha=1
    bottles_clean_up
    Set_Current_Time time=afternoon
    kill name=m_bottles_man
    wait 1 gameframe
    Forced_create name=m_bottles_man
    wait 1 gameframe
    m_bottles_man:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=(<how>.anim) weight=1 } ] }
    spawnscriptlater FailIfDead params={ name=m_bottles_man FailMessage=str_m_bottles_killed stage=first } id=bottles_scripts
    bottles_set_up
    hero:Teleport node=m_bottles_start orient
    StartMusicTrack track="music\vag\songs\N2NedTeachWolf" loop
    wait 0.5 seconds
    fadetoblack off time=0.5
endscript


script bottles_set_up
    change afterword_bottles_hero=0
    change afterword_bottles_man=0
    change afterword_bottles_nobody=0
    change afterword_bottles_too_close=0
    GetArraySize bottles_all
    <index>=0
    begin
        kill name=(bottles_all [ <index> ])
        <index>=(<index> + 1)
    repeat <array_size>
    wait 1 gameframe
    <index>=0
    begin
        Forced_create name=(bottles_all [ <index> ])
        <index>=(<index> + 1)
    repeat <array_size>
endscript


// Returns when Colton has won.
script bottles_play
    bottles_make_hud
    cm_objective text=str_m_bottles_goal
    begin
        // The idle would play over his aiming, and StandIdle puts his gun away.
        m_bottles_man:AI_GiveOrder name=behavior_stand
        spawnscriptlater bottles_man_listens id=bottles_listener
        spawnscriptlater bottles_man_shoots params={ how=<how> } id=bottles_man
        bottles_count
        killspawnedscript id=bottles_man
        killspawnedscript id=bottles_listener
        m_bottles_man:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=(<how>.anim) weight=1 } ] }
        wait 1 second
        if (afterword_bottles_hero > afterword_bottles_man)
            break
        endif
        if (afterword_bottles_hero < afterword_bottles_man)
            spawnscriptlater Failmission params={ FailMessage=str_m_bottles_lost }
            block
        endif
        cm_objective text=str_m_bottles_tie
        wait 2 seconds
        bottles_set_up
    repeat
    if ScreenElementExists id=bottles_hud
        DestroyScreenElement id=bottles_hud
    endif
endscript


script bottles_count
    <nobody>=0
    begin
        hero:obj_getposition
        if ((<pos>.(1.0, 0.0, 0.0)) < bottles_line)
            change afterword_bottles_too_close=1
        else
            change afterword_bottles_too_close=0
        endif
        if (afterword_bottles_nobody > <nobody>)
            <nobody>=(afterword_bottles_nobody)
            if (afterword_bottles_too_close=1)
                cm_objective text=str_m_bottles_close
            else
                cm_objective text=str_m_bottles_bullets
            endif
        endif
        bottles_show
        if ((afterword_bottles_hero + afterword_bottles_man + afterword_bottles_nobody) > 9)
            break
        endif
        wait 1 gameframe
    repeat
endscript


bottles_man_shots = 0

script bottles_man_listens
    begin
        BlockUntilEvent type=broadcast_shotfired details={ attacker=m_bottles_man }
        change bottles_man_shots=(bottles_man_shots + 1)
        wait 1 gameframe
    repeat
endscript


// He aims at the boards under one bottle after another. Whether he hits is up to chance.
script bottles_man_shoots
    begin
        <index>=(random( @ 0 @ 1 @ 2 @ 3 @ 4 @ 5 @ 6 @ 7 @ 8 @ 9))
        begin
            <bottle>=(bottles_all [ <index> ])
            if IsCreated <bottle>
                break
            endif
            <index>=(<index> + 1)
            if (<index> > 9)
                <index>=0
            endif
            wait 1 gameframe
        repeat
        m_bottles_man:shoot enemy_node=(bottles_aims [ <index> ])
        // Not for ever: he may not get his shot, and then he tries another one.
        <shots>=(bottles_man_shots)
        <fired>=0
        begin
            if (bottles_man_shots > <shots>)
                <fired>=1
                break
            endif
            wait 1 gameframe
        repeat 180
        if (<fired>=1)
            <roll>=randomrange (0.0, 100.0)
            if (<roll> < (<how>.hits))
                if IsCreated <bottle>
                    afterword_bottle_break objid=<bottle> who=man
                endif
            endif
        endif
        wait (<how>.pause) seconds
    repeat
endscript


script bottles_make_hud
    if ScreenElementExists id=bottles_hud
        DestroyScreenElement id=bottles_hud
    endif
    SetScreenElementLock id=player1_panel_container off
    CreateScreenElement {
        id=bottles_hud
        type=textelement
        parent=player1_panel_container
        pos=(30.0, 110.0)
        just=[ left top ]
        scale=(1.3, 1.5)
        rgba=(hud_color.mission_meter_text)
        font=small
        text=""
        shadow
        shadow_rgba=(hud_color.gun_barrel)
        shadow_offs=(1.0, 1.0)
    }
    bottles_show
endscript


script bottles_show
    if ScreenElementExists id=bottles_hud
        FormatText textname=text "YOU: %a   OLD MAN: %b" a=(afterword_bottles_hero) b=(afterword_bottles_man)
        SetScreenElementProps id=bottles_hud text=<text>
    endif
endscript


// One line of talk, with the camera on who, for long enough to read it. The other one
// would stand in front of the camera.
script bottles_say
    if (<who>=hero)
        m_bottles_man:hide
        hero:unhide
    else
        hero:hide
        m_bottles_man:unhide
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
        m_bottles_man:unhide
        hero:unhide
    endif
endscript
