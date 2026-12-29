// Ned's Bottle: a drink with One Eye Bill where Ned died, until the bounty hunters come
// for Bill. Then the letter.
m_neds_bottle_checkpoints = {
    visit = {
        checkpoint
        text = str_m_neds_bottle_visit
        restartnode = m_neds_bottle_start
        zone = "z_steamboat"
        run = neds_bottle_visit
    }
    fight = {
        checkpoint
        text = str_m_neds_bottle_fight
        restartnode = m_neds_bottle_start_fight
        zone = "z_steamboat"
        run = neds_bottle_fight
    }
}

script m_neds_bottle_DEINIT
    custom_mission_deinit
    MapArrowHide
    EndMusicTrack
endscript


script neds_bottle_visit
    Set_Current_Time time=evening
    neds_bottle_bill
    m_neds_bottle_bill:AI_GiveOrder name=Behavior_FollowPath params={ movement_desc=walk_fast waypoint=m_neds_bottle_way_1 }
    SetMapArrowTarget obj=m_neds_bottle_bill
    MapArrowShow
    cm_objective text=str_m_neds_bottle_visit_goal
    GetNode m_neds_bottle_way_2
    <there>=(<node>.pos)
    begin
        GetDistance objecta=m_neds_bottle_bill posb=<there>
        <his>=<dist_atob>
        GetDistance objecta=hero posb=<there>
        if ((<his> < 150) && (<dist_atob> < 350))
            break
        endif
        wait 5 gameframes
    repeat
    MapArrowHide
    neds_bottle_talk
    afterword_say start with=m_neds_bottle_bill who=m_neds_bottle_bill text=str_m_neds_bottle_say_1 words=7
    afterword_say with=m_neds_bottle_bill who=hero text=str_m_neds_bottle_say_2 words=8
    afterword_say with=m_neds_bottle_bill who=m_neds_bottle_bill text=str_m_neds_bottle_say_3 words=9
    afterword_say with=m_neds_bottle_bill who=hero text=str_m_neds_bottle_say_4 words=8
    afterword_say end with=m_neds_bottle_bill who=m_neds_bottle_bill text=str_m_neds_bottle_say_5 words=7
endscript


script neds_bottle_fight
    Set_Current_Time time=evening
    StartMusicTrack track="music\vag\songs\C2FollowReed" loop
    neds_bottle_bill
    m_neds_bottle_bill:Teleport node=m_neds_bottle_way_2
    m_neds_bottle_bill:aiinfo_setinvincible
    m_neds_bottle_bill:AI_GiveOrder name=Style_Balanced
    cm_objective text=str_m_neds_bottle_fight_goal
    <peds>=[ m_neds_bottle_hunter_1 m_neds_bottle_hunter_2 m_neds_bottle_hunter_3 m_neds_bottle_hunter_4 ]
    afterword_create peds=<peds>
    afterword_send peds=[ m_neds_bottle_hunter_1 m_neds_bottle_hunter_3 ] at=hero
    afterword_send peds=[ m_neds_bottle_hunter_2 m_neds_bottle_hunter_4 ] at=m_neds_bottle_bill
    BlockUntilDead deathlist=<peds>
    wait 2 seconds
    cm_objective text=str_m_neds_bottle_more
    <peds>=[ m_neds_bottle_hunter_5 m_neds_bottle_hunter_6 m_neds_bottle_hunter_7 m_neds_bottle_hunter_8 ]
    afterword_create peds=<peds>
    afterword_send peds=[ m_neds_bottle_hunter_5 m_neds_bottle_hunter_7 ] at=hero
    afterword_send peds=[ m_neds_bottle_hunter_6 m_neds_bottle_hunter_8 ] at=m_neds_bottle_bill
    BlockUntilDead deathlist=<peds>
    EndMusicTrack
    wait 2 seconds
    neds_bottle_talk
    afterword_say start with=m_neds_bottle_bill who=m_neds_bottle_bill text=str_m_neds_bottle_say_6 words=9
    afterword_say with=m_neds_bottle_bill who=hero text=str_m_neds_bottle_letter_1 words=6
    afterword_say with=m_neds_bottle_bill who=hero text=str_m_neds_bottle_letter_2 words=7
    afterword_say with=m_neds_bottle_bill who=hero text=str_m_neds_bottle_letter_3 words=5
    afterword_say with=m_neds_bottle_bill who=hero text=str_m_neds_bottle_letter_4 words=6
    afterword_say end with=m_neds_bottle_bill who=m_neds_bottle_bill text=str_m_neds_bottle_say_7 words=10
    cm_complete
endscript


script neds_bottle_bill
    if not IsAlive name=m_neds_bottle_bill
        Forced_create name=m_neds_bottle_bill
        wait 1 gameframe
        m_neds_bottle_bill:aiinfo_setinvincible
    endif
endscript


script neds_bottle_talk
    m_neds_bottle_bill:AI_GiveOrder name=Behavior_CustomAnimLoop params={ anims=[ { anim=Ped_Male_TallkIdle weight=1 } ] }
endscript
