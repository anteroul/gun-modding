// 1: only once the game is 100% complete. 0: from the start of free roam.
afterword_needs_100 = 1

// 1: One Eye Bill is there before the end of the story. His letter gives it away.
afterword_ned_early = 0

// What's done is kept in the game's own saved flags. It uses numbers up to 123
// and there are 256, so 200 and up are for this mod. Don't renumber them: saves
// have them. The challenges have 182 to 199. A new heroinfo tag won't do instead: reading one that a save
// doesn't have crashes the game.
AFTERWORD_HUNTER_DONE = 200
AFTERWORD_HUNTER_MET = 201
AFTERWORD_TRAIN_DONE = 202
AFTERWORD_TRAIN_MET = 203
AFTERWORD_FORT_DONE = 204
AFTERWORD_FORT_MET = 205
AFTERWORD_BOTTLES_DONE = 206
AFTERWORD_BOTTLES_MET = 207
AFTERWORD_KRAGEN_DONE = 208
AFTERWORD_KRAGEN_MET = 209
AFTERWORD_HORSE_DONE = 217
AFTERWORD_HORSE_MET = 218
// 219 is POKER_EMPIRE_WON, in the poker mod.
AFTERWORD_DEBT_DONE = 220
AFTERWORD_DEBT_MET = 221
AFTERWORD_DUEL_DONE = 222
AFTERWORD_DUEL_MET = 223
AFTERWORD_ROPE_DONE = 224
AFTERWORD_ROPE_MET = 225
AFTERWORD_BELL_DONE = 226
AFTERWORD_BELL_MET = 227
AFTERWORD_NED_DONE = 228
AFTERWORD_NED_MET = 229
AFTERWORD_BANK_DONE = 231
AFTERWORD_BANK_MET = 232
AFTERWORD_SHINE_DONE = 233
AFTERWORD_SHINE_MET = 234
AFTERWORD_NAME_DONE = 235
AFTERWORD_STAND_DONE = 236
AFTERWORD_STAND_MET = 237
AFTERWORD_OUTHOUSE_DONE = 238
AFTERWORD_OUTHOUSE_MET = 239
// The challenge board: that Colton has read it, the prizes, and the best scores: 7 flags each, from the ones up.
AFTERWORD_BOARD_MET = 182
AFTERWORD_BEARS_DONE = 183
AFTERWORD_HOLLISTER_DONE = 184
AFTERWORD_SHOWDOWN_DONE = 185
AFTERWORD_BEARS_BEST = 186
AFTERWORD_HOLLISTER_BEST = 193
// Nothing sets this yet: the last story mission will.
AFTERWORD_FINALE_DONE = 230
GUN_STORE_HENRY = 210
GUN_STORE_COLT = 211
GUN_STORE_PISTOL_LOADER = 212
GUN_STORE_RIFLE_LOADER = 213
GUN_STORE_FLASK = 214
GUN_STORE_DYNAMITE = 215
GUN_STORE_HORSE = 216

// Pat Denton on the Night Train, and on whose gold it was once it has been robbed.
str_afterword_train_1 = "Magruder's last gold leaves here tonight, by train."
str_afterword_train_2 = "It's blood money, and the law can't touch it."
str_afterword_train_3 = "Good thing I ain't the law."
str_afterword_train_4 = "Then I'll be looking the other way."
str_afterword_news_1 = "Kid! An army captain was here, asking for you."
str_afterword_news_2 = "Silas Holloway. He was guarding Magruder's gold."
str_afterword_news_3 = "I never saw that gold."
str_afterword_news_4 = "He won't hear it. He wants you dead."
str_afterword_news_5 = "He has Magruder's men, and boats on the river."
str_afterword_news_6 = "He means to burn the Indians out of the fort."
str_afterword_news_7 = "Then I have to warn Fights-at-Dawn."
str_afterword_stand_1 = "The captain camps where the railroad forks."
str_afterword_stand_2 = "He has a gun on a wagon. It never stops."
str_afterword_stand_3 = "How many men with it?"
str_afterword_stand_4 = "Many. But every horse we have is saddled."
str_afterword_stand_5 = "He came to burn my people. Now we come to him."
str_afterword_stand_6 = "We ride straight at him. Come."

// The mail rider below Kragen's mountain.
str_afterword_kragen_1 = "Hold up, mister. Don't go up that mountain."
str_afterword_kragen_2 = "The Kragen boys shot me, and took the mail."
str_afterword_kragen_3 = "How many are up there?"
str_afterword_kragen_4 = "A whole camp of them, at the old mill."
str_afterword_kragen_5 = "And Joe Kragen. He's fond of dynamite."
str_afterword_kragen_6 = "Then I'll go up there quietly."
str_afterword_kragen_7 = "Kill him, and there's twenty dollars in it."

// The rancher whose horse was stolen.
str_afterword_horse_1 = "Hey! That man's on my horse!"
str_afterword_horse_2 = "I got down for water, and he just rode off."
str_afterword_horse_3 = "Which way did he go?"
str_afterword_horse_4 = "West. Bring her back, and don't shoot her!"

// The gambler outside Hoodoo's in Empire.
str_afterword_debt_1 = "You cleaned me out. That money wasn't mine."
str_afterword_debt_2 = "You put it on the table."
str_afterword_debt_3 = "I owe it to a man called Pruitt. Today."
str_afterword_debt_4 = "Just stand beside me while I ask for more time."

// The young gun outside the Alhambra.
str_afterword_duel_1 = "You're Colton White. They say you're fast."
str_afterword_duel_2 = "Who says?"
str_afterword_duel_3 = "Nobody who's still alive. That's why I'm asking."

// The barber's brother, by the water tower.
str_afterword_rope_1 = "They're hanging my brother! He did nothing!"
str_afterword_rope_2 = "Who is?"
str_afterword_rope_3 = "The Red Hand. They think he's Colton White."
str_afterword_rope_4 = "Some man robbed the mail, and gave that name."
str_afterword_rope_5 = "I'm Colton White. That wasn't me."
str_afterword_rope_6 = "Then you know it wasn't him. Please, get up there!"

// The preacher at the meeting house.
str_afterword_bell_1 = "The bell stays, mister. I ring it every evening."
str_afterword_bell_2 = "Every raider in these hills can hear it."
str_afterword_bell_3 = "So can my son. He rode out, and never came back."
str_afterword_bell_4 = "And if they come before he does?"
str_afterword_bell_5 = "Then I'd be glad of the company. Until dark?"

// The man in the outhouse, through the door.
str_afterword_outhouse_1 = "Psst! Mister! Are they gone?"
str_afterword_outhouse_2 = "Who?"
str_afterword_outhouse_3 = "Two fellas. I sold them a map to Magruder's gold."
str_afterword_outhouse_4 = "Is there any?"
str_afterword_outhouse_5 = "So they keep asking. They went to get an axe."
str_afterword_outhouse_6 = "Stay until they've calmed down? I'll pay you $20."

// One Eye Bill at the Alhambra.
str_afterword_ned_1 = "You're Ned White's boy. They call me Bill."
str_afterword_ned_2 = "One Eye Bill. There was a price on you."
str_afterword_ned_3 = "There still is. Ned and I used to drink here."
str_afterword_ned_4 = "I owe him a bottle. And I have a letter of his."
str_afterword_ned_5 = "Ned is dead."
str_afterword_ned_6 = "I know. Take me to where it happened."

// The federal marshal at the jail in Empire.
str_afterword_shine_1 = "You got that son of a bitch Hoodoo, hey?"
str_afterword_shine_2 = "Is that a problem, marshal?"
str_afterword_shine_3 = "Maybe you've got what it takes to be a lawman after all."
str_afterword_shine_4 = "I got some moonshiners that need taking care of."
str_afterword_shine_5 = "Hoodoo controlled the firewater here. Now anybody brews it."
str_afterword_shine_6 = "And you want it to stop."
str_afterword_shine_7 = "One of them sells it in the alley up the street. Bring him in."
str_afterword_shine_8 = "Then find their stills, and blow them to kingdom come!"

// Chavez, by the road below Empire.
str_afterword_bank_1 = "Colton! Magruder is dead, but his money isn't."
str_afterword_bank_2 = "Where is it?"
str_afterword_bank_3 = "Right here in the Empire bank, in the safe."
str_afterword_bank_4 = "And you want to take it out."
str_afterword_bank_5 = "Soapy talks to the teller. I bring the horses."
str_afterword_bank_6 = "Soapy? How are his hands?"
str_afterword_bank_7 = "Two fingers short. He wants them paid for."

// Missions that strangers send you on. They are side missions: Colton keeps his
// own things, and gets back to where he was. on_complete is for cm_complete.
missionlinks = #merge {
    // The buffalo-hunt mod's mission.
    afterword_hunter = {
        text = "THE HUNTER"
        name = "m_s_hb"
        level = Level_WWW
        ped = 20
        next = m_s_master
        start_zone = "Z_badlands"
        type = side
        stranger
        on_complete = afterword_complete
        done = AFTERWORD_HUNTER_DONE
        award_text = "THE STRANGER PAYS UP"
        award = [ { stat=Cash increment=5 } ]
    }
    // Kragen's Stronghold from the minigames mod, but for someone else: Hoodoo
    // Brown is dead by now.
    afterword_kragen = {
        text = "KRAGEN'S STRONGHOLD"
        name = "m_kragen"
        level = Level_WWW
        ped = 20
        next = m_s_master
        start_zone = "z_foothilln"
        // Go to the foot of the climb, wherever the mission is started from.
        force_restart
        type = side
        stranger
        on_complete = afterword_complete
        done = AFTERWORD_KRAGEN_DONE
        award_text = "THE MAIL RIDER PAYS UP"
        award = [ { stat=Cash increment=20 } ]
        load_text = "The Kragen boys have dug in on the mountain above Piper Lake. They robbed the mail and left the rider for dead. Hardly a horse can make the climb, so it's on foot from here, all the way up to Joe Kragen."
    }
    // The minigames, from the challenge board in Empire. target is what the prize is for,
    // best the first of the flags with the best score.
    afterword_bears = {
        text = "BEAR HUNT"
        name = "m_bears"
        level = Level_WWW
        ped = 20
        next = m_s_master
        start_zone = "Z_Hunt"
        time = afternoon
        force_restart
        type = side
        stranger
        on_complete = afterword_challenge_complete
        done = AFTERWORD_BEARS_DONE
        best = AFTERWORD_BEARS_BEST
        target = 15
        award = [ { stat=Cash increment=25 } ]
        load_text = "The grizzlies have come down into the mountain pass, and the Blackfeet have had to leave their camp to them. You have five minutes: kill as many as you can. They come out of the woods, up from the river and from between the tipis, and before long they come together."
    }
    afterword_hollister = {
        text = "HOLLISTER'S DYNAMITE RUN"
        name = "m_hollister"
        level = Level_WWW
        ped = 20
        next = m_s_master
        start_zone = "z_LVWest"
        time = afternoon
        force_restart
        type = side
        stranger
        on_complete = afterword_challenge_complete
        done = AFTERWORD_HOLLISTER_DONE
        best = AFTERWORD_HOLLISTER_BEST
        target = 15
        award = [ { stat=Cash increment=25 } ]
        load_text = "Hollister won't stay dead. He's come to Empire with dynamite strapped to his chest, and he means to take you with him. You have five minutes: kill him as many times as you can, and don't let him get close."
    }
    afterword_showdown = {
        text = "SHOWDOWN IN DODGE"
        name = "m_showdown"
        level = Level_WWW
        ped = 20
        next = m_s_master
        start_zone = "z_dodge"
        tod = tod_manager_default_evening
        sky = "evening_sky"
        force_restart
        type = side
        stranger
        on_complete = afterword_challenge_complete
        done = AFTERWORD_SHOWDOWN_DONE
        award = [ { stat=Cash increment=25 } ]
        load_text = "The Red Hand gang has come back to Dodge, and they mean to burn what's left of it. Denton is short of deputies. He asked for one man who can shoot straight."
    }
}

// The game's own script, which runs whenever free roam starts, plus the
// strangers. The scripts they need are in m_s_master_scripts.q.
script mastersidemissioninit
    begin
        if (SideMissionAwarding=0)
            break
        endif
        wait 1 gameframe
    repeat
    begin
        if (IsMissionTextLoaded mission=m_s_master)
            break
        endif
        wait 1 gameframe
    repeat
    FormatText checksumname=mission_checksum "%s" s=<mission>
    if not StructureContains structure=(missionlinks.<mission_checksum>) zones
        ScriptAssert "No links found in Mission %s (intro mission), add Zones = [ M_S_Master ]?" s=<mission>
    endif
    mastersidemission=((missionlinks.<mission_checksum>.zones) [ 0 ])
    FormatText checksumname=monitor_checksum textname=mytext "%s_Zone_Monitor" s=(missionlinks.<mastersidemission>.name)
    spawnscriptlater <monitor_checksum>
    spawnscriptlater afterword_hunter_watch
    spawnscriptlater afterword_denton_watch
    spawnscriptlater afterword_fort_watch
    spawnscriptlater afterword_bottles_watch
    spawnscriptlater afterword_kragen_watch
    spawnscriptlater afterword_horse_watch
    spawnscriptlater afterword_debt_watch
    spawnscriptlater afterword_duel_watch
    spawnscriptlater afterword_rope_watch
    spawnscriptlater afterword_bell_watch
    spawnscriptlater afterword_outhouse_watch
    spawnscriptlater afterword_bank_watch
    spawnscriptlater afterword_shine_watch
    spawnscriptlater afterword_name_watch
    spawnscriptlater afterword_stand_watch
    spawnscriptlater afterword_board_watch
    if (afterword_ned_early=1)
        SetGlobalFlag flag=AFTERWORD_FINALE_DONE
    endif
    spawnscriptlater afterword_ned_watch
    spawnscriptlater afterword_clear_tracks
    spawnscriptlater gun_store_watch
    gun_store_give_rifles
    gun_store_apply_upgrades
endscript


// Magruder's train lies wrecked on the siding by his mine after the story. The
// railroad runs again, so it is gone. Played again, the story still has it.
script afterword_clear_tracks
    wait 1 second
    if afterword_open
        ChangeNodeFlag nodeflag_z_mine_train 0
        ChangeNodeFlag nodeflag_z_mineskirts_train 0
    endif
endscript


// Is there still a stranger to meet? after is what has to be done first.
script afterword_open
    if GotParam after
        if not getGlobalFlag flag=<after>
            return false
        endif
    endif
    if GotParam done
        if getGlobalFlag flag=<done>
            return false
        endif
    endif
    if (afterword_needs_100=1)
        if not getGlobalFlag flag=ALL_GAME_COMPLETED
            return false
        endif
        // The flag stays when the story is played again. m_jh_intro is the free
        // roam after the story.
        hero:heroinfo_getmainmission
        if not (<main_mission>=m_jh_intro)
            return false
        endif
    endif
    return true
endscript


// One line of Colton's talk with someone, with the camera on who, for long enough to
// read its words. The other one would stand in front of the camera.
script afterword_say with=afterword_denton
    if (<who>=hero)
        <with>:hide
        hero:unhide
    else
        hero:hide
        <with>:unhide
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
        <with>:unhide
        hero:unhide
    endif
endscript


// Colton starts in the saddle, wherever his own horse was.
script afterword_saddle_up
    if not hero:ride_getmountid
        hero:CreatePedlifeHorse
        if CompositeObjectExists herohorse
            hero:SnapHeroToHorse
        endif
    endif
endscript


// Bring in peds, with arrows to them on the radar.
script afterword_create
    GetArraySize <peds>
    <index>=0
    begin
        Forced_create name=(<peds> [ <index> ])
        <index>=(<index> + 1)
    repeat <array_size>
    wait 1 gameframe
    killspawnedscript id=custom_mission_arrows
    spawnscriptlater SetMapArrowGroup params={ group=<peds> } id=custom_mission_arrows
endscript


// Everyone in peds goes for at.
script afterword_send
    GetArraySize <peds>
    <index>=0
    begin
        <ped>=(<peds> [ <index> ])
        if IsAlive name=<ped>
            <ped>:AI_GiveOrder name=Style_Aggressive params={ threats=[ { name=<at> init_danger=20000 min_danger=20000 } ] }
        endif
        <index>=(<index> + 1)
    repeat <array_size>
endscript


// Spawned with noqbid: it outlives the pak the strangers are in.
script afterword_enter
    DisableRestartNodes
    fadetoblack on time=0.4 alpha=1.0
    wait 0.6 seconds
    hero:inventory_save_mission
    hero:inventory_save_checkpoint
    Mission_Load_Fadeout
    SideMission side_mission=<mission> restart_stage=<stage> asyncload=0
endscript


// Spawned with noqbid by cm_complete when a stranger's mission is won. He pays
// once: a mission played again from the pause menu is only for fun.
script afterword_complete
    GetMissionName
    <link>=(missionlinks.<mission>)
    <done>=(<link>.done)
    <paid>=0
    if getGlobalFlag flag=<done>
        <paid>=1
    endif
    SetGlobalFlag flag=<done>
    if (<paid>=1)
        afterword_success brief="YOU COMPLETED THE MISSION"
    else
        if not GotParam award
            <award>=(<link>.award)
        endif
        afterword_success award=<award> brief=(<link>.award_text)
    endif
endscript


// The same for a challenge. There is a prize for reaching the target once, and a best
// score to beat after that.
script afterword_challenge_complete
    GetMissionName
    <link>=(missionlinks.<mission>)
    <done>=(<link>.done)
    <won>=1
    <brief>="YOU COMPLETED THE CHALLENGE"
    <descrip>=""
    if StructureContains structure=<link> best
        <kills>=(minigame_kills)
        afterword_best_get first=(<link>.best)
        if (<kills> > <best>)
            FormatText textname=brief "NEW BEST: %k" k=<kills>
            afterword_best_set first=(<link>.best) score=<kills>
        else
            FormatText textname=brief "YOU GOT %k. YOUR BEST IS %b" k=<kills> b=<best>
        endif
        if (<kills> < (<link>.target))
            <won>=0
            if not getGlobalFlag flag=<done>
                FormatText textname=descrip "The prize is for %t." t=(<link>.target)
            endif
        endif
    endif
    if getGlobalFlag flag=<done>
        <won>=0
    endif
    if (<won>=1)
        SetGlobalFlag flag=<done>
        afterword_success award=(<link>.award) brief=<brief> back=afterword_board_back
    else
        afterword_success brief=<brief> descrip=<descrip> back=afterword_board_back
    endif
endscript


script afterword_success descrip=""
    SetGlobalFlag flag=STATE_MISSION_COMPLETE
    kill_start_key_binding
    pausegame
    root_window:settags awards_finished=false
    if GotParam award
        AwardStats stats=<award>
        HUD_mission_success stats=<award> brief=<brief>
    else
        // The game's own only has its standard line when there is nothing to win.
        HUD_close_objective
        hide_screen_effects
        HUD_fancy_message {
            title="SUCCESS!"
            dims=(640.0, 128.0)
            brief=<brief>
            descrip=<descrip>
            buttons
            show_success_icon
        }
        HUD_mission_success_button
        SetScreenElementLock id=fancy_message_anchor on
        SpawnScriptNow GUN_SFX_Mission_Completed
    endif
    begin
        root_window:getsingletag awards_finished
        if (<awards_finished>=true)
            break
        endif
        wait 5 gameframes
    repeat
    restore_start_key_binding
    if GotParam back
        <back>
    endif
    ExitSideMission
endscript


// A challenge ends at the board, wherever it was. This has to come before the way out:
// the game crashes when it changes zones while free roam is loading.
script afterword_board_back
    fadetoblack on time=0 alpha=1.0
    JumpToZone zone="z_LVWest" pos=(3700.0, -80.0, -2150.0)
    wait 2 gameframes
    hero:Teleport position=(3700.0, -80.0, -2150.0)
endscript


// A score of up to 127 in 7 flags, the ones first.
script afterword_best_get
    <best>=0
    <bit>=1
    <flag>=<first>
    begin
        if getGlobalFlag flag=<flag>
            <best>=(<best> + <bit>)
        endif
        <bit>=(<bit> + <bit>)
        <flag>=(<flag> + 1)
    repeat 7
    return best=<best>
endscript


script afterword_best_set
    if (<score> > 127)
        <score>=127
    endif
    <bit>=64
    <flag>=(<first> + 6)
    begin
        if (<score> < <bit>)
            UnSetGlobalFlag flag=<flag>
        else
            SetGlobalFlag flag=<flag>
            <score>=(<score> - <bit>)
        endif
        <bit>=(<bit> / 2)
        <flag>=(<flag> - 1)
    repeat 7
endscript


// How many bottles are broken, and by whom: here, as the bottles call it both in free
// roam and in the mission.
afterword_bottles_hero = 0
afterword_bottles_man = 0
afterword_bottles_nobody = 0
// 1 when Colton is too close for his shots to count.
afterword_bottles_too_close = 0
// The old man lost the second round too.
afterword_bottles_won_twice = 0
afterword_bottles_award_twice = [ { stat=Cash increment=15 } ]

script animload_afterword_drunk LoadFunction=LoadAnim
    SetReferenceChecksum gun
    <LoadFunction> <...> name="anims\Ped_Male\Drunk\Ped_Male_Drunk_Idle.ska" descchecksum=Ped_Male_Drunk_Idle
endscript


// A torch to the fuse, a laugh, and Colton's way out of the mine.
script animload_afterword_shine LoadFunction=LoadAnim
    SetReferenceChecksum gun
    <LoadFunction> <...> name="anims\Missions\M_BF\RedHandGang\RedHandGang_Kneel.ska" descchecksum=RedHandGang_Kneel
    <LoadFunction> <...> name="anims\Missions\M_EF\Ped_Calsoldier\M_EF_Ped_CalSoldier_Party_Laugh.ska" descchecksum=M_EF_Ped_CalSoldier_Party_Laugh
    <LoadFunction> <...> name="anims\Missions/M_SS/Ped_Denton\M_SS_Ped_Denton_Dive.ska" descchecksum=M_SS_Ped_Denton_Dive
endscript


// The woman under the tree.
script animload_afterword_name LoadFunction=LoadAnim
    SetReferenceChecksum gun
    <LoadFunction> <...> name="anims\Missions/M_SS/Ped_Soapy\M_SS_Ped_Soapy_IdleTied.ska" descchecksum=M_SS_Ped_Soapy_IdleTied
endscript


script animload_afterword_beg LoadFunction=LoadAnim
    SetReferenceChecksum gun
    <LoadFunction> <...> name="anims\Missions\M_S_RE2\Ped_Male\M_S_RE2_Ped_Male_Beg.ska" descchecksum=M_S_RE2_Ped_Male_Beg
endscript


// Kicking a door in.
script animload_afterword_kick LoadFunction=LoadAnim
    SetReferenceChecksum gun
    <LoadFunction> <...> name="anims\Missions/M_SS/Ped_RHG\M_SS_Ped_RHG_Kick.ska" descchecksum=M_SS_Ped_RHG_Kick
endscript


script afterword_bottle_hit
    switch <hit_type>
        case gunshot_hit
        case explosion_hit
        case dynamite_hit
        case cannon_hit
        case explosion_splash_hit
        case blunt_hit
            obj_getid
            // Explosive rounds would break them all at once, so only bullets count.
            <who>=nobody
            if (<hit_type>=gunshot_hit)
                if not ObjectIsHero <attacker>
                    return
                endif
                if (afterword_bottles_too_close=0)
                    <who>=hero
                endif
            endif
            afterword_bottle_break objid=<objid> who=<who>
    endswitch
endscript


// Once for each bottle: a shotgun hits it with many pellets at the same time.
script afterword_bottle_break
    <objid>:getsingletag broken
    if GotParam broken
        return
    endif
    <objid>:settags broken=1
    switch <who>
        case hero
            change afterword_bottles_hero=(afterword_bottles_hero + 1)
        case man
            change afterword_bottles_man=(afterword_bottles_man + 1)
        default
            change afterword_bottles_nobody=(afterword_bottles_nobody + 1)
    endswitch
    <objid>:obj_getposition
    Bottle_Shatter objid=<objid> pos=(<pos> + (0.0, 9.0, 0.0)) dir=(0.0, 1.0, 0.0)
endscript


script afterword_bottles_complete
    if (afterword_bottles_won_twice=1)
        afterword_complete award=(afterword_bottles_award_twice)
    else
        afterword_complete
    endif
endscript


// The rifles are normal inventory items. This also gives them back to someone who
// took the mod out for a while.
script gun_store_give_rifles
    if getGlobalFlag flag=GUN_STORE_HENRY
        gun_store_give_rifle item=RIFLE_START
    endif
    if getGlobalFlag flag=GUN_STORE_COLT
        gun_store_give_rifle item=joe_kragen_rifle
    endif
endscript


script gun_store_give_rifle
    if not hero:heroinventory_hasitem type=rifle item=<item>
        hero:heroinventory_additem type=rifle item=<item> ammo=(weapons.<item>.bulletcapacity) no_equip
    endif
endscript


// A third level is a better second level: the game only knows two. Runs whenever free
// roam starts, so another save doesn't keep the values of the last one.
script gun_store_apply_upgrades
    <pistol>=0.5
    <rifle>=0.5
    <horse>=0.8
    <flask>=1
    <dynamite>=1
    if getGlobalFlag flag=GUN_STORE_PISTOL_LOADER
        <pistol>=0.35
    endif
    if getGlobalFlag flag=GUN_STORE_RIFLE_LOADER
        <rifle>=0.35
    endif
    if getGlobalFlag flag=GUN_STORE_HORSE
        <horse>=0.6
    endif
    if getGlobalFlag flag=GUN_STORE_FLASK
        <flask>=2
    endif
    if getGlobalFlag flag=GUN_STORE_DYNAMITE
        <dynamite>=3
    endif
    <scalar>={ (gunupgrades_scalarupgrades) speedloadp_2=<pistol> speedloadr_2=<rifle> horsehealth_1=<horse> }
    <additive>={ (gunupgrades_additiveupgrades) bonusswig_2=<flask> dynamitecap_2=<dynamite> }
    change gunupgrades_scalarupgrades=<scalar>
    change gunupgrades_additiveupgrades=<additive>
endscript
