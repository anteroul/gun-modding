// Noclip. The hero is paused, so gravity and collision don't touch them, and a
// script moves them along the camera's direction instead.

// Units per second. The hero runs at 250.
noclip_speed = 700
noclip_fast_speed = 2800

// The game still listens for three quick taps of reload (L3), a leftover debug
// shortcut that killed the horse you were riding. It now starts noclip. The
// action button ends it: a paused hero doesn't get button events.
script DEBUG_KillHorse
    if hero:ride_getmountid
        noclip_message text="GET OFF YOUR HORSE TO USE NOCLIP"
        return
    endif
    killspawnedscript id=noclip_script
    spawnscriptlater noqbid noclip_run id=noclip_script
endscript


script noclip_run
    hero:pause
    hero:obj_getposition
    <hero_pos>=<pos>
    noclip_message text="NOCLIP ON - ACTION TO LAND"
    GetStartTime
    begin
        wait 1 gameframe
        if not IsCreated hero
            return
        endif
        // A checkpoint or a cutscene put the hero somewhere else: let go.
        hero:obj_getposition
        <moved>=(<pos> - <hero_pos>)
        if ((<moved>.<moved>) > 10000.0)
            break
        endif
        GetElapsedTime starttime=<starttime>
        GetStartTime
        if (inside_pause=0)
            // Every frame, because closing the pause menu unpauses the hero.
            hero:pause
            if ControllerPressed white
                // Wait for the release, or the hero would also use whatever
                // is in reach.
                begin
                    wait 1 gameframe
                    if not ControllerPressed white
                        break
                    endif
                repeat
                break
            endif
            <speed>=(noclip_speed)
            if ControllerPressed r1
                <speed>=(noclip_fast_speed)
            endif
            <step>=(<speed> * <elapsedtime> * 0.001)
            // Pushing the stick forward makes lefty negative.
            GetAnalogueInfo controller=0
            skatercam0:aimcamera_getcurrentfacing
            <side>=(<facing> * (0.0, 1.0, 0.0))
            <hero_pos>=(<hero_pos> - (<facing> * (<lefty> * <step>)) + (<side> * (<leftx> * <step>)))
            if ControllerPressed x
                <hero_pos>=(<hero_pos> + ((0.0, 1.0, 0.0) * <step>))
            endif
            if ControllerPressed circle
                <hero_pos>=(<hero_pos> - ((0.0, 1.0, 0.0) * <step>))
            endif
            hero:obj_setposition position=<hero_pos>
        endif
    repeat
    hero:unpause
    hero:navcollision_reset
    hero:walk_nofallingdamage
    noclip_message text="NOCLIP OFF"
endscript


script noclip_message
    create_panel_message id=noclip_message text=<text> time=1500 pos=(320.0, 100.0)
endscript
