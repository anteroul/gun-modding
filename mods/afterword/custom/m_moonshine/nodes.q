// Empire's jail and the alley up the street, the five stills, and the mine. The scenery
// is written by moonshine_stills.py. The waypoints come first, since links counts nodes.
nodes = [
    {
        cell_id = 1243
        pos = (38200.0, -1799.9, -18550.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_ring_01
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 1 ]
    }
    {
        cell_id = 1154
        pos = (38420.0, -1802.8, -18850.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_ring_02
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 2 ]
    }
    {
        cell_id = 1165
        pos = (38300.0, -1818.9, -19200.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_ring_03
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 3 ]
    }
    {
        cell_id = 1165
        pos = (37950.0, -1807.6, -19300.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_ring_04
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 4 ]
    }
    {
        cell_id = 1062
        pos = (37550.0, -1806.7, -19250.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_ring_05
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 5 ]
    }
    {
        cell_id = 993
        pos = (37500.0, -1825.1, -19080.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_ring_06
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 6 ]
    }
    {
        cell_id = 1275
        pos = (37800.0, -1808.4, -19130.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_ring_07
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 7 ]
    }
    {
        cell_id = 1165
        pos = (38130.0, -1803.7, -19150.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_ring_08
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 0 ]
    }
    {
        cell_id = 3896
        pos = (6560.0, -154.9, -2330.0)
        angles = (0.0, 3.0000, 0.0)
        name = m_moonshine_start
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 4006
        pos = (6845.0, -153.7, -1540.0)
        angles = (0.0, 0.4000, 0.0)
        name = m_moonshine_start_talk
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 3896
        pos = (6720.0, -158.2, -2230.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_out
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 3655
        pos = (7350.0, -122.3, -3640.0)
        angles = (0.0, 2.3562, 0.0)
        name = m_moonshine_seller
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Moonshiner
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3656
        pos = (7400.0, -120.5, -3690.0)
        angles = (0.0, -0.7854, 0.0)
        name = m_moonshine_buyer
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3656
        pos = (7330.0, -119.1, -3740.0)
        angles = (0.0, 0.1974, 0.0)
        name = m_moonshine_friend_1
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3656
        pos = (7430.0, -122.5, -3630.0)
        angles = (0.0, -1.6952, 0.0)
        name = m_moonshine_friend_2
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 8964
        pos = (6712.0, -153.6, -1801.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_moonshine_deputy
        class = pedestrian
        type = Ped_Empire_Deputy
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MoonshineDeputy
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4007
        pos = (6790.0, -153.4, -1400.0)
        angles = (0.0, 2.7686, 0.0)
        name = m_moonshine_deputy_cell
        class = pedestrian
        type = Ped_Empire_Deputy
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MoonshineDeputy
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4007
        pos = (6880.0, -153.5, -1450.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_moonshine_tied
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Moonshiner
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4007
        pos = (6852.0, -153.6, -1490.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_slap
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 4007
        pos = (6870.0, -118.0, -1470.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_chair_use
        class = gameobject
        type = Ghost
        createdatstart
        AbsentInNetGames
        RenderToViewport
        model = "none"
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 4006
        pos = (6880.0, -138.0, -1500.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_cell
        class = gameobject
        type = Ghost
        createdatstart
        AbsentInNetGames
        RenderToViewport
        model = "none"
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 8977
        pos = (6718.0, -138.0, -2110.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_jail_door
        class = gameobject
        type = Ghost
        createdatstart
        AbsentInNetGames
        RenderToViewport
        model = "none"
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 3914
        pos = (7850.0, -127.5, -2950.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_street_1
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3914
        pos = (7950.0, -126.0, -3050.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_street_2
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4487
        pos = (6880.0, -143.0, -3250.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_gap_1
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4487
        pos = (6860.0, -143.6, -3120.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_gap_2
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4148
        pos = (6250.0, -151.7, -1850.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_river_1
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4148
        pos = (6240.0, -164.5, -1650.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_river_2
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4033
        pos = (6300.0, -159.9, -2700.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_north_1
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4033
        pos = (6330.0, -167.2, -2620.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_north_2
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3664
        pos = (7150.0, 111.0, -1885.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_moonshine_roof_1
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 10000
        lod_dist1 = 400
        lod_dist2 = 600
    }
    {
        cell_id = 3892
        pos = (7320.0, 111.0, -1885.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_moonshine_roof_2
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 10000
        lod_dist1 = 400
        lod_dist2 = 600
    }
    {
        cell_id = 7099
        pos = (13630.0, 445.0, -19540.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_still_1
        class = gameobject
        type = Ghost
        createdatstart
        AbsentInNetGames
        RenderToViewport
        model = "none"
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 9557
        pos = (23170.0, -236.0, -15570.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_still_2
        class = gameobject
        type = Ghost
        createdatstart
        AbsentInNetGames
        RenderToViewport
        model = "none"
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 7739
        pos = (26620.0, -1410.0, -13690.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_still_3
        class = gameobject
        type = Ghost
        createdatstart
        AbsentInNetGames
        RenderToViewport
        model = "none"
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 8808
        pos = (32200.0, -1382.0, -18650.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_still_4
        class = gameobject
        type = Ghost
        createdatstart
        AbsentInNetGames
        RenderToViewport
        model = "none"
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 9438
        pos = (37930.0, -1766.0, -18840.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_still_5
        class = gameobject
        type = Ghost
        createdatstart
        AbsentInNetGames
        RenderToViewport
        model = "none"
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 7092
        pos = (13607.0, 380.6, -18809.0)
        angles = (0.0, 2.8000, 0.0)
        name = m_moonshine_start_1
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 7094
        pos = (13560.0, 383.1, -19020.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_bombs_11
        class = gameobject
        type = Thrown_Molotov_Infinite
        RenderToViewport
        createdatstart
        save_collectable
        profile = Collectable_Thrown_Molotov_Infinite
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 7102
        pos = (13670.0, 442.1, -19600.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_barrel_11
        class = gameobject
        type = WhiskeyBarrel01
        RenderToViewport
        createdatstart
        profile = Object_WhiskeyBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 7102
        pos = (13560.0, 421.5, -19570.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_barrel_12
        class = gameobject
        type = WhiskeyBarrel01
        RenderToViewport
        createdatstart
        profile = Object_WhiskeyBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 7097
        pos = (13600.0, 373.8, -19400.0)
        angles = (0.0, -0.2111, 0.0)
        name = m_moonshine_guard_11
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 7098
        pos = (13660.0, 378.4, -19380.0)
        angles = (0.0, 0.1853, 0.0)
        name = m_moonshine_guard_12
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 7093
        pos = (13450.0, 386.9, -18990.0)
        angles = (0.0, -0.3163, 0.0)
        name = m_moonshine_guard_13
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 7104
        pos = (13250.0, 394.9, -18930.0)
        angles = (0.0, -0.5571, 0.0)
        name = m_moonshine_guard_14
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 7097
        pos = (13580.0, 376.4, -19250.0)
        angles = (0.0, -0.1707, 0.0)
        name = m_moonshine_guard_15
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9528
        pos = (22700.0, -229.5, -14750.0)
        angles = (0.0, 2.4000, 0.0)
        name = m_moonshine_start_2
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 9535
        pos = (22830.0, -356.3, -15060.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_bombs_21
        class = gameobject
        type = Thrown_Molotov_Infinite
        RenderToViewport
        createdatstart
        save_collectable
        profile = Collectable_Thrown_Molotov_Infinite
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 9557
        pos = (23260.0, -305.8, -15330.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_bombs_22
        class = gameobject
        type = Thrown_Molotov_Infinite
        RenderToViewport
        createdatstart
        save_collectable
        profile = Collectable_Thrown_Molotov_Infinite
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 9557
        pos = (23230.0, -282.2, -15620.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_barrel_21
        class = gameobject
        type = WhiskeyBarrel01
        RenderToViewport
        createdatstart
        profile = Object_WhiskeyBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 9549
        pos = (23120.0, -270.8, -15620.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_barrel_22
        class = gameobject
        type = WhiskeyBarrel01
        RenderToViewport
        createdatstart
        profile = Object_WhiskeyBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 9543
        pos = (22960.0, -406.5, -15120.0)
        angles = (0.0, -0.4366, 0.0)
        name = m_moonshine_guard_21
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9538
        pos = (23330.0, -333.7, -15050.0)
        angles = (0.0, 0.2985, 0.0)
        name = m_moonshine_guard_22
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9557
        pos = (23240.0, -287.1, -15600.0)
        angles = (0.0, 1.9757, 0.0)
        name = m_moonshine_guard_23
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9549
        pos = (23130.0, -283.3, -15480.0)
        angles = (0.0, -0.4182, 0.0)
        name = m_moonshine_guard_24
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9559
        pos = (23350.0, -309.0, -15620.0)
        angles = (0.0, 1.8417, 0.0)
        name = m_moonshine_guard_25
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1184
        pos = (32700.0, -1423.6, -18150.0)
        angles = (0.0, -2.4000, 0.0)
        name = m_moonshine_start_4
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 8798
        pos = (32300.0, -1416.6, -18380.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_bombs_41
        class = gameobject
        type = Thrown_Molotov_Infinite
        RenderToViewport
        createdatstart
        save_collectable
        profile = Collectable_Thrown_Molotov_Infinite
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 8816
        pos = (32160.0, -1421.3, -18730.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_barrel_41
        class = gameobject
        type = WhiskeyBarrel01
        RenderToViewport
        createdatstart
        profile = Object_WhiskeyBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 8814
        pos = (32260.0, -1419.6, -18720.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_barrel_42
        class = gameobject
        type = WhiskeyBarrel01
        RenderToViewport
        createdatstart
        profile = Object_WhiskeyBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 8804
        pos = (32120.0, -1417.1, -18560.0)
        angles = (0.0, -0.7266, 0.0)
        name = m_moonshine_guard_41
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 8802
        pos = (32280.0, -1422.7, -18560.0)
        angles = (0.0, 0.7266, 0.0)
        name = m_moonshine_guard_42
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 8816
        pos = (32100.0, -1421.5, -18720.0)
        angles = (0.0, -2.1815, 0.0)
        name = m_moonshine_guard_43
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 8800
        pos = (32350.0, -1417.5, -18420.0)
        angles = (0.0, 0.5779, 0.0)
        name = m_moonshine_guard_44
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 8808
        pos = (32030.0, -1429.1, -18640.0)
        angles = (0.0, -1.5120, 0.0)
        name = m_moonshine_guard_45
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1243
        pos = (38600.0, -1817.3, -18400.0)
        angles = (0.0, -2.2000, 0.0)
        name = m_moonshine_start_5
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 1277
        pos = (38180.0, -1801.3, -18650.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_bombs_51
        class = gameobject
        type = Thrown_Molotov_Infinite
        RenderToViewport
        createdatstart
        save_collectable
        profile = Collectable_Thrown_Molotov_Infinite
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 1165
        pos = (37980.0, -1794.1, -18920.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_barrel_51
        class = gameobject
        type = WhiskeyBarrel01
        RenderToViewport
        createdatstart
        profile = Object_WhiskeyBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 9438
        pos = (37870.0, -1812.3, -18880.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_barrel_52
        class = gameobject
        type = WhiskeyBarrel01
        RenderToViewport
        createdatstart
        profile = Object_WhiskeyBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 9440
        pos = (38000.0, -1805.3, -18760.0)
        angles = (0.0, 0.7188, 0.0)
        name = m_moonshine_guard_51
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1278
        pos = (38040.0, -1795.6, -18900.0)
        angles = (0.0, 2.0701, 0.0)
        name = m_moonshine_guard_52
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1275
        pos = (37850.0, -1811.1, -18920.0)
        angles = (0.0, -2.3562, 0.0)
        name = m_moonshine_guard_53
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1165
        pos = (38180.0, -1798.3, -19040.0)
        angles = (0.0, 2.2455, 0.0)
        name = m_moonshine_guard_54
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1273
        pos = (37700.0, -1812.0, -18900.0)
        angles = (0.0, -1.8260, 0.0)
        name = m_moonshine_guard_55
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1243
        pos = (38200.0, -1799.9, -18550.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_moonshine_irish
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Irish
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1243
        pos = (38200.0, -1799.9, -18550.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_moonshine_irish_horse
        class = pedestrian
        type = horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        profile = Ped_Horse
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 3002
        pos = (27480.0, -1323.2, -11580.0)
        angles = (0.0, -1.6000, 0.0)
        name = m_moonshine_start_3
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 7742
        pos = (27200.0, -1239.1, -11690.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_mine_door
        class = gameobject
        type = Ghost
        createdatstart
        AbsentInNetGames
        RenderToViewport
        model = "none"
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 3002
        pos = (27480.0, -1323.2, -11580.0)
        angles = (0.0, 1.6000, 0.0)
        name = m_moonshine_start_fourth
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 786
        pos = (27800.0, -1181.2, -11250.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_hero_away
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 3002
        pos = (27330.0, -1258.0, -11760.0)
        angles = (0.0, 0.6947, 0.0)
        name = m_moonshine_guard_31
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 5204
        pos = (27260.0, -1288.5, -11560.0)
        angles = (0.0, 1.6615, 0.0)
        name = m_moonshine_guard_32
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 7748
        pos = (26580.0, -1501.7, -12500.0)
        angles = (0.0, 0.1543, 0.0)
        name = m_moonshine_guard_33
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 7747
        pos = (26450.0, -1509.6, -12650.0)
        angles = (0.0, 0.3218, 0.0)
        name = m_moonshine_guard_34
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 7750
        pos = (26640.0, -1510.5, -12780.0)
        angles = (0.0, 0.0137, 0.0)
        name = m_moonshine_guard_35
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 7751
        pos = (26610.0, -1473.1, -13350.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_start_escape
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 7752
        pos = (26560.0, -1486.9, -13080.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_walk_from
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 7739
        pos = (26575.0, -1462.5, -13500.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_walk_to
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 7752
        pos = (26660.0, -1486.8, -13120.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_moonshine_torch
        Extra_Anims = animload_afterword_shine
        class = pedestrian
        type = Ped_RedGang05
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang05
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 7751
        pos = (26600.0, -1477.1, -13270.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_fuse_at
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 7739
        pos = (26560.0, -1448.0, -13740.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_tnt_1
        class = gameobject
        type = TNTBarrel01
        RenderToViewport
        explosive
        profile = Object_TNTBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 7739
        pos = (26690.0, -1444.6, -13730.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_tnt_2
        class = gameobject
        type = TNTBarrel01
        RenderToViewport
        explosive
        profile = Object_TNTBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 7739
        pos = (26540.0, -1450.8, -13640.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_tnt_3
        class = gameobject
        type = TNTBarrel01
        RenderToViewport
        explosive
        profile = Object_TNTBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 7739
        pos = (26710.0, -1453.9, -13600.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_tnt_4
        class = gameobject
        type = TNTBarrel01
        RenderToViewport
        explosive
        profile = Object_TNTBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 7739
        pos = (26470.0, -1441.6, -13560.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_tnt_5
        class = gameobject
        type = TNTBarrel01
        RenderToViewport
        explosive
        profile = Object_TNTBarrel01
        suspenddistance = 0
        lod_dist1 = 800
        lod_dist2 = 801
    }
    {
        cell_id = 7739
        pos = (26620.0, -1449.9, -13690.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_blast_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 7751
        pos = (26600.0, -1472.9, -13350.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_blast_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 7749
        pos = (26640.0, -1495.4, -13000.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_blast_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 7748
        pos = (26580.0, -1510.1, -12650.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_blast_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 7745
        pos = (26600.0, -1477.4, -12300.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_blast_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 7743
        pos = (26650.0, -1416.0, -12030.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_blast_6
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 7743
        pos = (26900.0, -1328.0, -11850.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_blast_7
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 7743
        pos = (26640.0, -1424.8, -12060.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_run_from
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 10056
        pos = (27950.0, -1057.5, -13200.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_horse_away
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 5204
        pos = (27350.0, -1317.4, -11615.0)
        angles = (0.0, 1.5000, 0.0)
        name = m_moonshine_outside
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 3002
        pos = (27460.0, -1326.0, -11480.0)
        angles = (0.0, 1.5000, 0.0)
        name = m_moonshine_horse_ready
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 3002
        pos = (27280.0, -1290.2, -11620.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_run_to
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 784
        pos = (27780.0, -1326.0, -11605.0)
        angles = (0.0, -1.6000, 0.0)
        name = m_moonshine_boss
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Irish
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 786
        pos = (27850.0, -1326.0, -11530.0)
        angles = (0.0, -0.4000, 0.0)
        name = m_moonshine_boss_horse
        class = pedestrian
        type = horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        profile = Ped_Horse
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 3002
        pos = (27560.0, -1326.0, -11560.0)
        angles = (0.0, 1.0000, 0.0)
        name = m_moonshine_boss_up
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Irish
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3002
        pos = (27560.0, -1326.0, -11560.0)
        angles = (0.0, 1.0000, 0.0)
        name = m_moonshine_boss_up_horse
        class = pedestrian
        type = horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        profile = Ped_Horse
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 3002
        pos = (27660.0, -1326.0, -11640.0)
        angles = (0.0, -1.9000, 0.0)
        name = m_moonshine_rider
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3002
        pos = (27660.0, -1326.0, -11640.0)
        angles = (0.0, 1.2000, 0.0)
        name = m_moonshine_rider_horse
        class = pedestrian
        type = horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        profile = Ped_Horse
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 3002
        pos = (27440.0, -1324.1, -11520.0)
        angles = (0.0, -2.0000, 0.0)
        name = m_moonshine_side_1
        Extra_Anims = animload_afterword_shine
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3002
        pos = (27460.0, -1317.3, -11700.0)
        angles = (0.0, -1.2000, 0.0)
        name = m_moonshine_side_2
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3002
        pos = (27205.0, -1256.2, -11640.0)
        angles = (0.0, 1.6000, 0.0)
        name = m_moonshine_mount
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 786
        pos = (27890.0, -1329.9, -11680.0)
        angles = (0.0, 1.1800, 0.0)
        name = m_moonshine_rider_at
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 3002
        pos = (27450.0, -1216.6, -11200.0)
        angles = (0.0, 1.2000, 0.0)
        name = m_moonshine_boss_waits
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 786
        pos = (27850.0, -1326.0, -11610.0)
        angles = (0.0, 1.1800, 0.0)
        name = m_moonshine_boss_at
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 3002
        pos = (27235.0, -1274.4, -11550.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_side_to_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 3002
        pos = (27300.0, -1233.9, -11780.0)
        angles = (0.0, 0.0000, 0.0)
        name = m_moonshine_side_to_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (13630.0, 403.0, -19540.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_fire_1
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (13630.0, 403.0, -19540.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_pot_1
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (13630.0, 403.0, -19540.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_worm_1
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (13630.0, 403.0, -19540.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_crates_1
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (23170.0, -278.0, -15570.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_fire_2
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (23170.0, -278.0, -15570.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_pot_2
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (23170.0, -278.0, -15570.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_worm_2
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (23170.0, -278.0, -15570.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_crates_2
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (26620.0, -1452.0, -13690.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_fire_3
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (26620.0, -1452.0, -13690.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_pot_3
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (26620.0, -1452.0, -13690.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_worm_3
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (26620.0, -1452.0, -13690.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_crates_3
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (32200.0, -1424.0, -18650.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_fire_4
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (32200.0, -1424.0, -18650.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_pot_4
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (32200.0, -1424.0, -18650.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_worm_4
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (32200.0, -1424.0, -18650.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_crates_4
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (37930.0, -1808.0, -18840.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_fire_5
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (37930.0, -1808.0, -18840.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_pot_5
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (37930.0, -1808.0, -18840.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_worm_5
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (37930.0, -1808.0, -18840.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_crates_5
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (23330.0, -315.0, -15450.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_tent_2
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (32330.0, -1418.0, -18520.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_tent_4
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (38090.0, -1808.0, -18960.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_tent_5
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (23080.0, -296.0, -15390.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_wagon_2
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (23080.0, -296.0, -15390.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_wheels_2
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (32060.0, -1429.0, -18480.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_wagon_4
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (32060.0, -1429.0, -18480.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_wheels_4
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (37760.0, -1820.0, -19000.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_wagon_5
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (37760.0, -1820.0, -19000.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_wheels_5
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (6880.0, -155.0, -1450.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_chair
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (26590.0, -1478.0, -13290.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_fuse
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    // The burning end of the fuse.
    {
        pos = (26590.0, -1478.0, -13290.0)
        angles = (0.0, 0.0, 0.0)
        name = m_moonshine_spark
        class = gameobject
        type = Ghost
        AbsentInNetGames
        RenderToViewport
        model = "none"
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
]
