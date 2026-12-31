// The clock and the counter of the minigames that count kills for five minutes. How it
// went stays in these after the mission's own scripts are gone.
minigame_time_limit = 300
minigame_seconds = 0
minigame_kills = 0

script minigame_start
    minigame_stop
    change minigame_seconds=(minigame_time_limit)
    change minigame_kills=0
    // One flask for the five minutes. The game doesn't fill it after a death.
    hero:canteen_fill
    minigame_make_hud
endscript


script minigame_start_clock
    spawnscriptlater minigame_clock
endscript


script minigame_stop
    killspawnedscript name=minigame_clock
    if ScreenElementExists id=minigame_hud
        DestroyScreenElement id=minigame_hud
    endif
endscript


script minigame_clock
    begin
        wait 1 seconds
        change minigame_seconds=(minigame_seconds - 1)
        minigame_show_time
        if (minigame_seconds < 1)
            break
        endif
    repeat
endscript


// One more, and ammunition for it, but no whiskey.
script minigame_kill
    change minigame_kills=(minigame_kills + 1)
    minigame_show_kills
    GetArraySize CarriedWeaponTypeList
    <index>=0
    begin
        hero:AddAmmo WeaponType=(CarriedWeaponTypeList [ <index> ]) amount=10
        <index>=(<index> + 1)
    repeat <array_size>
endscript


script minigame_make_hud
    SetScreenElementLock id=player1_panel_container off
    CreateScreenElement {
        id=minigame_hud
        type=ContainerElement
        parent=player1_panel_container
        pos=(30.0, 110.0)
        just=[ left top ]
    }
    CreateScreenElement {
        id=minigame_hud_time
        type=textelement
        parent=minigame_hud
        pos=(0.0, 0.0)
        just=[ left top ]
        scale=(1.5, 1.7)
        rgba=(hud_color.mission_meter_text)
        font=small
        text=""
        shadow
        shadow_rgba=(hud_color.gun_barrel)
        shadow_offs=(1.0, 1.0)
    }
    CreateScreenElement {
        id=minigame_hud_kills
        type=textelement
        parent=minigame_hud
        pos=(0.0, 30.0)
        just=[ left top ]
        scale=(1.0, 1.15)
        rgba=(hud_color.mission_meter_text)
        font=small
        text=""
        shadow
        shadow_rgba=(hud_color.gun_barrel)
        shadow_offs=(1.0, 1.0)
    }
    minigame_show_time
    minigame_show_kills
endscript


script minigame_show_kills
    FormatText textname=text "KILLS: %d" d=(minigame_kills)
    SetScreenElementProps id=minigame_hud_kills text=<text>
endscript


script minigame_show_time
    <minutes>=0
    <seconds>=(minigame_seconds)
    begin
        if (<seconds> < 60)
            break
        endif
        <minutes>=(<minutes> + 1)
        <seconds>=(<seconds> - 60)
    repeat
    <zero>=""
    if (<seconds> < 10)
        <zero>="0"
    endif
    FormatText textname=text "%m:%z%s" m=<minutes> z=<zero> s=<seconds>
    SetScreenElementProps id=minigame_hud_time text=<text>
    if (minigame_seconds < 11)
        DoScreenElementMorph id=minigame_hud_time rgba=(player_health_hurt)
    endif
endscript
