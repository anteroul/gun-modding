// Bad Debt: stand beside the gambler while he asks for more time, and then keep him
// alive when he doesn't get it.
m_bad_debt_checkpoints = {
    walk = {
        checkpoint
        text = str_m_bad_debt_walk
        restartnode = m_bad_debt_start
        zone = "z_lvwest"
        run = bad_debt_walk
    }
    fight = {
        checkpoint
        text = str_m_bad_debt_fight
        restartnode = m_bad_debt_start_fight
        zone = "z_lvwest"
        run = bad_debt_fight
    }
}
bad_debt_first = [ m_bad_debt_shark m_bad_debt_man_1 m_bad_debt_man_2 ]
bad_debt_late = [ m_bad_debt_late_1 m_bad_debt_late_2 m_bad_debt_late_3 m_bad_debt_late_4 ]

script m_bad_debt_DEINIT
    custom_mission_deinit
    killspawnedscript id=bad_debt_scripts
    hide_mission_meter
    MapArrowHide
    EndMusicTrack
endscript


script bad_debt_walk
    bad_debt_gambler stage=walk
    bad_debt_men
    m_bad_debt_gambler:AI_GiveOrder name=Behavior_FollowPath params={ movement_desc=walk_fast waypoint=m_bad_debt_way_1 }
    SetMapArrowTarget obj=m_bad_debt_gambler
    MapArrowShow
    cm_objective text=str_m_bad_debt_walk_goal
    <late>=0
    begin
        wait 0.5 seconds
        m_bad_debt_shark:obj_getposition
        GetDistance objecta=m_bad_debt_gambler posb=<pos>
        <his>=<dist_atob>
        GetDistance objecta=hero posb=<pos>
        if ((<his> < 350) && (<dist_atob> < 500))
            break
        endif
        m_bad_debt_gambler:obj_getposition
        GetDistance objecta=hero posb=<pos>
        if (<dist_atob> > 1500)
            if (<late>=0)
                cm_objective text=str_m_bad_debt_far time=3
            endif
            <late>=(<late> + 1)
            if (<late>=30)
                spawnscriptlater Failmission params={ FailMessage=str_m_bad_debt_left }
                block
            endif
        else
            <late>=0
        endif
    repeat
    MapArrowHide
    m_bad_debt_gambler:StandIdle
    afterword_say start with=m_bad_debt_gambler who=m_bad_debt_gambler text=str_m_bad_debt_say_1 words=10
    afterword_say with=m_bad_debt_shark who=m_bad_debt_shark text=str_m_bad_debt_say_2 words=8
    afterword_say with=m_bad_debt_shark who=hero text=str_m_bad_debt_say_3 words=5
    afterword_say with=m_bad_debt_shark who=m_bad_debt_shark text=str_m_bad_debt_say_4 words=8
    afterword_say end with=m_bad_debt_shark who=m_bad_debt_shark text=str_m_bad_debt_say_5 words=3
endscript


// Half of them are after him, and half after Colton.
script bad_debt_fight
    killspawnedscript id=bad_debt_scripts
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    bad_debt_gambler stage=fight
    bad_debt_men
    m_bad_debt_gambler:Teleport node=m_bad_debt_way_3
    m_bad_debt_gambler:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_Cower weight=1 } ] }
    set_mission_meter_target target=m_bad_debt_gambler name=str_m_bad_debt_gambler
    show_mission_meter
    cm_objective text=str_m_bad_debt_fight_goal
    m_bad_debt_shark:aiinfo_sethealth 300
    bad_debt_attack ped=m_bad_debt_shark at=hero
    bad_debt_attack ped=m_bad_debt_man_1 at=m_bad_debt_gambler
    bad_debt_attack ped=m_bad_debt_man_2 at=hero
    BlockUntilDead deathlist=bad_debt_first
    wait 1 second
    cm_objective text=str_m_bad_debt_more
    GetArraySize bad_debt_late
    <index>=0
    begin
        Forced_create name=(bad_debt_late [ <index> ])
        <index>=(<index> + 1)
    repeat <array_size>
    wait 1 gameframe
    bad_debt_attack ped=m_bad_debt_late_1 at=m_bad_debt_gambler
    bad_debt_attack ped=m_bad_debt_late_2 at=hero
    bad_debt_attack ped=m_bad_debt_late_3 at=m_bad_debt_gambler
    bad_debt_attack ped=m_bad_debt_late_4 at=hero
    spawnscriptlater SetMapArrowGroup params={ group=bad_debt_late } id=custom_mission_arrows
    BlockUntilDead deathlist=bad_debt_late
    killspawnedscript id=bad_debt_scripts
    hide_mission_meter
    m_bad_debt_gambler:aiinfo_setinvincible
    m_bad_debt_gambler:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
    wait 1 second
    afterword_say start with=m_bad_debt_gambler who=m_bad_debt_gambler text=str_m_bad_debt_say_6 words=10
    afterword_say end with=m_bad_debt_gambler who=hero text=str_m_bad_debt_say_7 words=5
    cm_complete
endscript


script bad_debt_gambler
    if not IsAlive name=m_bad_debt_gambler
        Forced_create name=m_bad_debt_gambler
        wait 1 gameframe
    endif
    m_bad_debt_gambler:aiinfo_sethealth 700
    spawnscriptlater FailIfDead params={ name=m_bad_debt_gambler FailMessage=str_m_bad_debt_dead stage=<stage> } id=bad_debt_scripts
endscript


// They only stand there, and can't be hurt, until the talk is over.
script bad_debt_men
    <index>=0
    begin
        <ped>=(bad_debt_first [ <index> ])
        if not IsAlive name=<ped>
            Forced_create name=<ped>
            wait 1 gameframe
            <ped>:aiinfo_setinvincible
            <ped>:agent_initfactions faction_set=faction_generic_friend
            <ped>:StandIdle
        endif
        <index>=(<index> + 1)
    repeat 3
endscript


script bad_debt_attack
    <ped>:aiinfo_setinvincible off
    <ped>:agent_initfactions faction_set=faction_generic_enemy
    <ped>:AI_GiveOrder name=Style_Aggressive params={ threats=[ { name=<at> init_danger=200 min_danger=20 } ] }
endscript
