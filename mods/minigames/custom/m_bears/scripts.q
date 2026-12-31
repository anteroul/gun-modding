// Bear Hunt, after the PSP version's challenge: as many bears as Colton can kill in five
// minutes. At first there is one at a time, then two, then three. Every fifth is a big
// one. Dying starts the five minutes again.
m_bears_checkpoints = {
    hunt = {
        checkpoint
        text = str_m_bears_hunt
        restartnode = m_bears_start
        zone = "Z_Hunt"
        run = bears_hunt
    }
}
// Where each one comes from. pos is that of its node.
bears_places = [
    { ped=m_bears_01 pos=(56750.0, -1172.0, -26950.0) }
    { ped=m_bears_02 pos=(56950.0, -1197.0, -26400.0) }
    { ped=m_bears_03 pos=(57050.0, -1220.0, -28650.0) }
    { ped=m_bears_04 pos=(59500.0, -1293.0, -28700.0) }
    { ped=m_bears_05 pos=(59500.0, -1298.0, -27200.0) }
    { ped=m_bears_06 pos=(59450.0, -1255.0, -25900.0) }
]
bears_two_at = 240
bears_three_at = 120
bears_big_health = 1200
// None comes out where Colton stands.
bears_min_distance = 900
bears_lost_after = 40
bears_lost_distance = 1500
bears_count = 0
bears_last = 0

// The game's grizzly, but not asleep when nobody is close.
Ped_HuntedGrizzly = {
    grizzly_creation_params
    suspenddistance = 0
    faction = faction_animal_predator
    Appearance_Grizzly
    voice_profile = bear
}

script m_bears_DEINIT
    custom_mission_deinit
    bears_clean_up
    bears_camp_back
endscript


script bears_clean_up
    killspawnedscript name=bears_come
    killspawnedscript name=bears_more
    minigame_stop
endscript


// The Blackfeet and their buffalo are gone while the bears are here: a bear that one of
// them killed would count as Colton's.
script bears_camp_empty
    change Life_Max_Objects=0
    KillAllPedlifeObjects
endscript


script bears_camp_back
    change Life_Max_Objects=Default_Life_Max_Objects
endscript


script bears_hunt
    bears_clean_up
    bears_camp_empty
    change bears_count=0
    change bears_last=0
    minigame_start
    cm_objective text=str_m_bears_goal
    wait 2 seconds
    minigame_start_clock
    spawnscriptlater bears_come
    spawnscriptlater bears_more
    begin
        if (minigame_seconds < 1)
            break
        endif
        wait 1 gameframe
    repeat
    bears_end
endscript


script bears_end
    killspawnedscript name=bears_come
    killspawnedscript name=bears_more
    killspawnedscript name=minigame_clock
    // The ones that are left don't get him after time.
    GetArraySize bears_places
    <index>=0
    begin
        <ped>=((bears_places [ <index> ]).ped)
        if IsAlive name=<ped>
            kill name=<ped>
        endif
        <index>=(<index> + 1)
    repeat <array_size>
    FormatText textname=result "TIME'S UP! YOU KILLED %d BEARS" d=(minigame_kills)
    if (minigame_kills=1)
        <result>="TIME'S UP! YOU KILLED ONE BEAR"
    endif
    cm_objective text=<result> time=6
    wait 6 seconds
    cm_complete
endscript


script bears_more
    begin
        if (minigame_seconds < bears_two_at)
            break
        endif
        wait 1 gameframe
    repeat
    cm_objective text=str_m_bears_two time=2
    spawnscriptlater bears_come
    begin
        if (minigame_seconds < bears_three_at)
            break
        endif
        wait 1 gameframe
    repeat
    cm_objective text=str_m_bears_three time=2
    spawnscriptlater bears_come
endscript


// One bear after another. There are as many bears as there are of these.
script bears_come
    begin
        bears_pick
        change bears_count=(bears_count + 1)
        Forced_create name=<ped>
        wait 1 gameframe
        <ped>:aiinfo_disablecanincapacitate
        <big>=(bears_count)
        begin
            if (<big> < 5)
                break
            endif
            <big>=(<big> - 5)
        repeat
        if (<big>=0)
            <ped>:aiinfo_sethealth (bears_big_health)
        endif
        <ped>:AI_GiveOrder name=Style_Bear params={ threats=[ { name=hero init_danger=20000 min_danger=20000 } ] }
        <since>=(minigame_seconds)
        <lost>=0
        begin
            if not IsAlive name=<ped>
                break
            endif
            <ped>:aiinfo_gethealth
            if (<health> < 1)
                break
            endif
            // One that never found the way makes room for another.
            if ((<since> - minigame_seconds) > bears_lost_after)
                <since>=(minigame_seconds)
                <ped>:obj_getposition
                <at>=<pos>
                hero:obj_getposition
                GetDistance posa=<at> posb=<pos>
                if (<dist_atob> > bears_lost_distance)
                    <lost>=1
                    kill name=<ped>
                    break
                endif
            endif
            wait 1 gameframe
        repeat
        if (<lost>=0)
            minigame_kill
        endif
        wait 2 seconds
    repeat
endscript


// A place to come from: any but the last one, with no bear of its own and away from Colton.
// One that lies dead still counts as alive until its place is used again.
script bears_pick
    begin
        <index>=(bears_last + random( @ 1 @ 2 @ 3 @ 4 @ 5))
        if (<index> > 5)
            <index>=(<index> - 6)
        endif
        <ped>=((bears_places [ <index> ]).ped)
        <health>=0
        if IsAlive name=<ped>
            <ped>:aiinfo_gethealth
        endif
        if (<health> < 1)
            <from>=((bears_places [ <index> ]).pos)
            hero:obj_getposition
            GetDistance posa=<from> posb=<pos>
            if (<dist_atob> > bears_min_distance)
                break
            endif
        endif
        wait 1 gameframe
    repeat
    change bears_last=<index>
    return ped=<ped>
endscript
