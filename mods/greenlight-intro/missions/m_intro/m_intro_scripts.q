// An early opening scene, probably made to pitch the game. It's the original
// script with these changes:
// - Commands that the finished game doesn't have are replaced: walking and
//   riding, the hanged man's animation, and the quote's text.
// - The west end of the town is gone, and with it the places of the shootout
//   and the execution. They're now in the street beside Hoodoo's saloon and in
//   front of it, with new camera positions.
// - The shootout and the riders are on screen for longer. The riders used to
//   be seen for a third of a second.
// - Marcus's lines have new names. The crowd's scream is another recording,
//   and the breaking saloon windows and the horses' dust are left out: they no
//   longer exist.
// - The sounds have a priority. Without one, most of them aren't heard.
// - It can be skipped, and ends in the main menu instead of a test map.
script M_Intro_DeInit
    killspawnedscript id=m_intro
    greenlight_intro_cleanup
endscript


script m_intro_begin
    hero:hide
    hero:disableplayerinput
    change Life_Max_Objects=0
    KillAllPedlifeObjects
    SetScreenElementLock id=root_window off
    CreateScreenElement {
    id=greenlight_intro_skip
    parent=root_window
    type=ContainerElement
    event_handlers=[ { pad_choose greenlight_intro_skipped } ]
    }
    FireEvent type=focus target=greenlight_intro_skip
    CreateScreenElement {
    id=greenlight_intro_quote
    parent=root_window
    type=ContainerElement
    pos=(0.0, 0.0)
    }
    CreateScreenElement { type=textelement parent=greenlight_intro_quote font=small text="Without exception there was" pos=(120.0, 220.0) just=[ left center ] rgba=[ 128 128 128 128 ] z_priority=10001 }
    CreateScreenElement { type=textelement parent=greenlight_intro_quote font=small text="no town which harbored" pos=(120.0, 240.0) just=[ left center ] rgba=[ 128 128 128 128 ] z_priority=10001 }
    CreateScreenElement { type=textelement parent=greenlight_intro_quote font=small text="a more disreputable gang" pos=(120.0, 260.0) just=[ left center ] rgba=[ 128 128 128 128 ] z_priority=10001 }
    CreateScreenElement { type=textelement parent=greenlight_intro_quote font=small text="of desperadoes, and outlaws" pos=(120.0, 280.0) just=[ left center ] rgba=[ 128 128 128 128 ] z_priority=10001 }
    CreateScreenElement { type=textelement parent=greenlight_intro_quote font=small text="than did Las Vegas, New Mexico..." pos=(120.0, 300.0) just=[ left center ] rgba=[ 128 128 128 128 ] z_priority=10001 }
    CreateScreenElement { type=textelement parent=greenlight_intro_quote font=small text="--historian Ralph Emerson Twitchell" pos=(120.0, 340.0) just=[ left center ] rgba=[ 128 128 128 128 ] z_priority=10001 }
    RunScriptOnScreenElement id=greenlight_intro_quote m_intro_quote_style
endscript


script greenlight_intro_skipped
    spawnscriptlater noqbid greenlight_intro_end
endscript


script m_intro_quote_style
    wait 7 seconds
    domorph time=1 alpha=0
    wait 1 second
    die
endscript


// The original also swung him about, with commands that people don't have
// anymore.
script M_Intro_HungDude
    AI_GiveOrder name=Behavior_CustomAnim params={ anim=Ped_Male_Hanging cycle }
endscript


script m_intro
    Combat_Enemy_L01=M_Intro_TRG_Ped_Combat_L01
    Combat_Enemy_L02=M_Intro_TRG_Ped_Combat_L02
    Combat_Enemy_L03=M_Intro_TRG_Ped_Combat_L03
    Combat_Enemy_R01=M_Intro_TRG_Ped_Combat_R01
    Combat_Enemy_R02=M_Intro_TRG_Ped_Combat_R02
    Combat_Enemy_R03=M_Intro_TRG_Ped_Combat_R03
    HorsebackRider01=M_Intro_TRG_Ped_Horse_01
    HorsebackRider02=M_Intro_TRG_Ped_Horse_02
    HorsebackRider03=M_Intro_TRG_Ped_Horse_03
    horse01=M_Intro_TRG_Horse_01
    horse02=M_Intro_TRG_Horse_02
    Horse03=M_Intro_TRG_Horse_03
    Execution01=M_Intro_TRG_Ped_Execution01
    checkpointstart <...>
    <state>=NOTHING
    COIM_PreAllocate peds=30
    begin
        GetCurrentCheckPointStageAndState <...>
        switch <stage>
            case Intro_Start_Mission
                switch <state>
                    case enter
                        CASE_VERIFY_ENTER state=<state> stage=<stage>
                    case restart
                        CASE_VERIFY_RESTART state=<state> stage=<stage>
                    case main
                        CASE_VERIFY_MAIN state=<state> stage=<stage>
                        hide_panel_stuff
                        fadetoblack on time=0.0 alpha=1.0
                        pausemusic 1
                        kill prefix="M_Intro_TRG_Ped_Combat"
                        kill prefix="M_Intro_TRG_Ped_Flee"
                        kill prefix="M_Intro_TRG_Ped_Hung"
                        KillSkaterCamAnim all
                        m_intro_begin
                        Forced_create name=M_Intro_TRG_Ped_Hung01
                        Forced_create name=M_Intro_LO_SwingingRope
                        M_Intro_TRG_Ped_Hung01:M_Intro_HungDude
                        M_Intro_LO_SwingingRope:obj_locktoobject objectname=M_Intro_TRG_Ped_Hung01 (0.0, 150.0, -5.0)
                        wait 10 frames
                        PlaySkaterCamAnim { virtual_cam
                        targetid=world
                        targetoffset=(-2829.2, 3679.8, -3540.2)
                        positionoffset=(6326.5, -121.2, -2226.6)
                        frames=30
                        play_hold
                        }
                        PlayStream West_Wind02 vol=200 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        cutscene_border_fade_in bottom_size=80 top_size=40
                        fadetoblack off time=3
                        PlayStream West_TrainWhistle01 vol=80 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        wait 150 frames
                        PlayStream West_PianoEnt02 vol=100 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        wait 100 frames
                        PlayStream HorseWhinny01 vol=100 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        wait 40 frames
                        Forced_create prefix="M_Intro_TRG_Ped_Combat"
                        Forced_create prefix="M_Intro_TRG_Ped_Flee"
                        Forced_create prefix="M_Intro_TRG_Ped_Flee"
                        wait 1 frames
                        // With obj_setposition they couldn't walk afterwards.
                        <Combat_Enemy_L01>:Teleport position=(2950.0, -55.0, -1695.0)
                        <Combat_Enemy_L02>:Teleport position=(2990.0, -55.0, -1660.0)
                        <Combat_Enemy_L03>:Teleport position=(3050.0, -55.0, -1625.0)
                        <Combat_Enemy_R01>:Teleport position=(2960.0, -55.0, -1480.0)
                        <Combat_Enemy_R02>:Teleport position=(3050.0, -55.0, -1495.0)
                        <Combat_Enemy_R03>:Teleport position=(3005.0, -55.0, -1460.0)
                        M_Intro_TRG_Ped_Flee_01:Teleport position=(3085.0, -55.0, -1850.0)
                        M_Intro_TRG_Ped_Flee_02:Teleport position=(2920.0, -55.0, -1800.0)
                        M_Intro_TRG_Ped_Flee_03:Teleport position=(3100.0, -55.0, -1745.0)
                        M_Intro_TRG_Ped_Flee_04:Teleport position=(3010.0, -55.0, -1760.0)
                        M_Intro_TRG_Ped_Flee_05:Teleport position=(2900.0, -55.0, -1650.0)
                        M_Intro_TRG_Ped_Flee_06:Teleport position=(3105.0, -55.0, -1600.0)
                        M_Intro_TRG_Ped_Flee_07:Teleport position=(2930.0, -55.0, -1540.0)
                        M_Intro_TRG_Ped_Flee_01:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=Z_LVWest_TRG_CoverNode_Empire_West_02 movement_desc={ movement=run_fast } }
                        M_Intro_TRG_Ped_Flee_02:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=Z_LVWest_TRG_CoverNode_Empire_West_123 movement_desc={ movement=run_fast } }
                        M_Intro_TRG_Ped_Flee_03:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=Z_LVWest_TRG_CoverNode_Empire_West_15 movement_desc={ movement=run_fast } }
                        M_Intro_TRG_Ped_Flee_04:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=Z_LVWest_TRG_CoverNode_Empire_West_02 movement_desc={ movement=run_fast } }
                        M_Intro_TRG_Ped_Flee_05:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=Z_LVWest_TRG_CoverNode_Empire_West_123 movement_desc={ movement=run_fast } }
                        M_Intro_TRG_Ped_Flee_06:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=Z_LVWest_TRG_CoverNode_Empire_West_120 movement_desc={ movement=run_fast } }
                        M_Intro_TRG_Ped_Flee_07:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=Z_LVWest_TRG_CoverNode_Empire_West_02 movement_desc={ movement=run_fast } }
                        wait 10 frames
                        StopStream
                        KillSkaterCamAnim all
                        PlaySkaterCamAnim { virtual_cam
                        targetid=world
                        targetoffset=(3000.0, -60.0, -1400.0)
                        positionoffset=(3000.0, 20.0, -2250.0)
                        frames=30
                        play_hold
                        }
                        PlayStream WWW_Gunshots03 vol=300 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        wait 10 frames
                        PlayStream M_BO_MattKragen02 vol=300 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        PlayStream m_s_re_c4_hostage_girl_scream vol=300 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        if IsAlive name=<Combat_Enemy_L01>
                            <Combat_Enemy_R01>:AI_GiveOrder name=Style_Aggressive params={ threats=[ { name=<Combat_Enemy_L01> init_danger=200 min_danger=20 } ] }
                        endif
                        if IsAlive name=<Combat_Enemy_L02>
                            <Combat_Enemy_R02>:AI_GiveOrder name=Style_Aggressive params={ threats=[ { name=<Combat_Enemy_L02> init_danger=200 min_danger=20 } ] }
                        endif
                        if IsAlive name=<Combat_Enemy_L03>
                            <Combat_Enemy_R03>:AI_GiveOrder name=Style_Aggressive params={ threats=[ { name=<Combat_Enemy_L03> init_danger=200 min_danger=20 } ] }
                        endif
                        PlayStream M_BO_Marcus04 vol=200 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        wait 20 frames
                        if IsAlive name=<Combat_Enemy_R01>
                            <Combat_Enemy_L01>:AI_GiveOrder name=Style_Aggressive params={ threats=[ { name=<Combat_Enemy_R01> init_danger=200 min_danger=20 } ] }
                        endif
                        if IsAlive name=<Combat_Enemy_R02>
                            <Combat_Enemy_L02>:AI_GiveOrder name=Style_Aggressive params={ threats=[ { name=<Combat_Enemy_R02> init_danger=200 min_danger=20 } ] }
                        endif
                        if IsAlive name=<Combat_Enemy_R03>
                            <Combat_Enemy_L03>:AI_GiveOrder name=Style_Aggressive params={ threats=[ { name=<Combat_Enemy_R03> init_danger=200 min_danger=20 } ] }
                        endif
                        PlayStream M_BO_MattKragen01 vol=100 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        PlayStream WWW_Gunshots04 vol=300 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        wait 10 frames
                        PlayStream M_BO_MattKragen02 vol=300 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        Forced_create prefix="M_Intro_TRG_Ped_SecondFlee"
                        wait 3 seconds
                        Forced_CreateOnHorse name=<HorsebackRider01> horse=<horse01>
                        Forced_CreateOnHorse name=<HorsebackRider02> horse=<horse02>
                        Forced_CreateOnHorse name=<HorsebackRider03> horse=<Horse03>
                        wait 1 gameframe
                        <HorsebackRider01>:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=Z_LVWest_TRG_LVWest_ObstacleRadius_01 movement_desc={ movement=run_fast } }
                        <HorsebackRider02>:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=Z_LVWest_TRG_LVWest_ObstacleRadius_02 movement_desc={ movement=run_fast } }
                        <HorsebackRider03>:AI_GiveOrder name=Behavior_MoveTo params={ waypoint=Z_LVWest_TRG_LVWest_ObstacleRadius_06 movement_desc={ movement=run_fast } }
                        M_Intro_TRG_Ped_SecondFlee_08:Flee object=M_Intro_TRG_Horse_01 distance=3000
                        M_Intro_TRG_Ped_SecondFlee_09:Flee object=M_Intro_TRG_Horse_02 distance=3000
                        M_Intro_TRG_Ped_SecondFlee_10:Flee object=M_Intro_TRG_Horse_03 distance=3000
                        M_Intro_TRG_Ped_SecondFlee_11:Flee object=M_Intro_TRG_Horse_01 distance=3000
                        M_Intro_TRG_Ped_SecondFlee_12:Flee object=M_Intro_TRG_Horse_02 distance=3000
                        M_Intro_TRG_Ped_SecondFlee_13:Flee object=M_Intro_TRG_Horse_03 distance=3000
                        M_Intro_TRG_Ped_SecondFlee_14:Flee object=M_Intro_TRG_Horse_01 distance=3000
                        wait 10 frames
                        KillSkaterCamAnim all
                        PlaySkaterCamAnim { virtual_cam
                        targetid=world
                        targetoffset=(-6009.0, -1162.2, -5070.0)
                        positionoffset=(3546.9, -2.0, -2360.6)
                        frames=30
                        play_hold
                        }
                        kill prefix="M_Intro_TRG_Ped_Combat"
                        kill prefix="M_Intro_TRG_Ped_Flee"
                        PlayStream m_s_re_c4_hostage_girl_scream vol=300 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        Forced_create prefix="M_Intro_TRG_Ped_Execution"
                        M_Intro_TRG_Ped_Execution01:Teleport position=(2950.0, -36.0, -2600.0)
                        M_Intro_TRG_Ped_Execution02:Teleport position=(2994.0, -36.0, -2518.0)
                        M_Intro_TRG_Ped_Execution02:aiinfo_sethealth 10
                        M_Intro_TRG_Ped_Execution01:StandIdle_Anim anims=[ { anim=Ped_male_spit1 weight=1 } ]
                        M_Intro_TRG_Ped_Execution02:StandIdle_Anim anims=[ { anim=Ped_Male_Cower weight=1 } ]
                        wait 4 seconds
                        KillSkaterCamAnim all
                        PlaySkaterCamAnim { virtual_cam
                        targetid=world
                        targetoffset=(-4140.0, 390.0, -7220.0)
                        positionoffset=(3110.0, -20.0, -2470.0)
                        frames=30
                        play_hold
                        }
                        kill prefix="M_Intro_TRG_Ped_Horse"
                        kill prefix="M_Intro_TRG_Horse"
                        kill prefix="M_Intro_TRG_Ped_SecondFlee"
                        wait 30 frames
                        PlayStream M_S_MarcusSpit vol=500 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        wait 90 frames
                        PlayStream M_S_MarcusInsult vol=500 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        wait 120 frames
                        M_Intro_TRG_Ped_Execution01:Autofire enemy=M_Intro_TRG_Ped_Execution02 max_hit_probability=1
                        BlockUntilDead { deathlist=[ M_Intro_TRG_Ped_Execution02 ] }
                        M_Intro_TRG_Ped_Execution02:CreateBulletHitBloodParticles { hit_bone=bone_stomach_lower, BulletSource=M_Intro_TRG_Ped_Execution_Spot }
                        M_Intro_TRG_Ped_Execution02:CreateBulletHitBloodParticles { hit_bone=bone_stomach_lower, BulletSource=M_Intro_TRG_Ped_Execution_Spot }
                        wait 30 frames
                        fadetoblack on time=2.0 alpha=1.0
                        spawnscriptlater cutscene_border_fade_out params={ dont_show_panel }
                        begin
                            M_Intro_TRG_Ped_Execution02:CreateBulletHitBloodParticles { hit_bone=bone_stomach_lower, BulletSource=M_Intro_TRG_Ped_Execution_Spot }
                            wait 10 frames
                        repeat 6
                        PlayStream WWW_Enemy_Full_Down_03 vol=500 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        wait 1 seconds
                        PlayStream M_S_MarcusLaugh vol=500 priority=StreamPriority_VoiceMission no_pitch_mod=1
                        wait 1 seconds
                        wait 30 frames
                        pausemusic 0
                        spawnscriptlater noqbid greenlight_intro_end
                        block
                    case exit
                        CASE_VERIFY_EXIT state=<state> stage=<stage>
                endswitch
            default
                CheckPointDefaultState <...>
        endswitch
    repeat
endscript
