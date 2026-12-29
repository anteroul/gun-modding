// Fastest Gun: three duels in the street, each against a faster man. They start with
// the church bell. A shot before it loses, and so does being slower than he is.
m_fastest_gun_checkpoints = {
    first = {
        checkpoint
        text = str_m_fastest_gun_first
        restartnode = m_fastest_gun_start
        zone = "z_dodge"
        run = fastest_gun_first
    }
    second = {
        checkpoint
        text = str_m_fastest_gun_second
        restartnode = m_fastest_gun_start
        force_restart
        zone = "z_dodge"
        run = fastest_gun_second
    }
    third = {
        checkpoint
        text = str_m_fastest_gun_third
        restartnode = m_fastest_gun_start
        force_restart
        zone = "z_dodge"
        run = fastest_gun_third
    }
}

script m_fastest_gun_DEINIT
    custom_mission_deinit
    killspawnedscript id=fastest_gun_scripts
endscript


script fastest_gun_first
    fastest_gun_man ped=m_fastest_gun_man_1
    fastest_gun_duel ped=m_fastest_gun_man_1 time=3.0
endscript


script fastest_gun_second
    fastest_gun_man ped=m_fastest_gun_man_2
    afterword_say start end with=m_fastest_gun_man_2 who=m_fastest_gun_man_2 text=str_m_fastest_gun_say_2 words=6
    fastest_gun_duel ped=m_fastest_gun_man_2 time=2.3
endscript


script fastest_gun_third
    fastest_gun_man ped=m_fastest_gun_man_3
    afterword_say start with=m_fastest_gun_man_3 who=m_fastest_gun_man_3 text=str_m_fastest_gun_say_3 words=10
    afterword_say end with=m_fastest_gun_man_3 who=hero text=str_m_fastest_gun_say_4 words=6
    fastest_gun_duel ped=m_fastest_gun_man_3 time=1.7
    wait 1.5 seconds
    cm_complete
endscript


script fastest_gun_man
    killspawnedscript id=fastest_gun_scripts
    Forced_create name=<ped>
    wait 1 gameframe
    <ped>:aiinfo_setinvincible
    <ped>:agent_initfactions faction_set=faction_generic_friend
    <ped>:StandIdle
endscript


// time is how long Colton has after the bell.
script fastest_gun_duel
    hero:Teleport node=m_fastest_gun_start
    cm_objective text=str_m_fastest_gun_wait
    spawnscriptlater fastest_gun_early id=fastest_gun_scripts
    spawnscriptlater fastest_gun_distance params={ ped=<ped> } id=fastest_gun_scripts
    // Different each time, so that it can't be learned.
    wait random( @ 4.0 @ 5.0 @ 6.2 @ 7.5) seconds
    killspawnedscript id=fastest_gun_scripts
    PlaySound ChurchBell_01 vol=100
    cm_objective text=str_m_fastest_gun_draw time=2
    <ped>:aiinfo_setinvincible off
    <ped>:aiinfo_sethealth 60
    <ped>:agent_initfactions faction_set=faction_generic_enemy
    <ped>:AI_GiveOrder name=Style_Aggressive params={ threats=[ { name=hero init_danger=50000 min_danger=50000 } ] }
    spawnscriptlater fastest_gun_limit params={ ped=<ped> time=<time> } id=fastest_gun_scripts
    BlockUntilDetailedEvent type=broadcast_die details={ subject=<ped> }
    killspawnedscript id=fastest_gun_scripts
    wait 1.5 seconds
endscript


script fastest_gun_early
    BlockUntilEvent type=broadcast_shotfired details={ attacker=hero }
    spawnscriptlater Failmission params={ FailMessage=str_m_fastest_gun_early }
endscript


script fastest_gun_distance
    begin
        wait 0.2 seconds
        <ped>:obj_getposition
        GetDistance objecta=hero posb=<pos>
        if ((<dist_atob> < 450) || (<dist_atob> > 900))
            spawnscriptlater Failmission params={ FailMessage=str_m_fastest_gun_moved }
            return
        endif
    repeat
endscript


script fastest_gun_limit
    wait <time> seconds
    if IsAlive name=<ped>
        spawnscriptlater Failmission params={ FailMessage=str_m_fastest_gun_slow }
    endif
endscript
