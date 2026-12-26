// The scene's files (m_intro) are still in the game, and so is this entry, but
// it has no start zone and carries on into a test map. The game couldn't load
// it either: it takes m_intro for the intro of a mission called m, and looks in
// that folder. `folder:` in mod.txt puts a copy there.
missionlinks = #merge {
    m_intro = {
        text = "Greenlight Intro"
        name = "M_Intro"
        level = Level_WWW
        ped = 20
        next = m_mainmenu
        start_zone = "z_LVWest"
        type = dev
        time = afternoon
        sky = "default_sky"
        custom_mission
    }
}

// The scene is over or was skipped. Spawned with noqbid: it outlives the
// mission's pak.
script greenlight_intro_end
    fadetoblack on time=0 alpha=1
    killspawnedscript id=m_intro
    greenlight_intro_cleanup
    pausegame
    create_main_menu
    fadetoblack off time=0
endscript


script greenlight_intro_cleanup
    if ScreenElementExists id=greenlight_intro_skip
        DestroyScreenElement id=greenlight_intro_skip
    endif
    if ScreenElementExists id=greenlight_intro_quote
        DestroyScreenElement id=greenlight_intro_quote
    endif
    if ScreenElementExists id=cutscene_anchor
        DestroyScreenElement id=cutscene_anchor
    endif
    StopaudioStreams
    KillSkaterCamAnim all
    pausemusic 0
    change Life_Max_Objects=Default_Life_Max_Objects
    hero:unhide
    hero:enableplayerinput
endscript
