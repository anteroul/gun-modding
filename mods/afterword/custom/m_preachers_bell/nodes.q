// The old meeting house by the river, below Empire. The waypoints come first, since links
// counts nodes: the raiders' round (1-5), and the way in for the last rider (6-8).
nodes = [
    {
        cell_id = 763
        pos = (8800.0, -214.5, -12000.0)
        angles = (0.0, 0.0, 0.0)
        name = m_preachers_bell_way_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 1 ]
    }
    {
        cell_id = 11092
        pos = (9600.0, -257.5, -11400.0)
        angles = (0.0, 0.0, 0.0)
        name = m_preachers_bell_way_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 2 ]
    }
    {
        cell_id = 11071
        pos = (9900.0, -270.7, -11200.0)
        angles = (0.0, 0.0, 0.0)
        name = m_preachers_bell_way_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 3 ]
    }
    {
        cell_id = 759
        pos = (9600.0, -268.2, -11800.0)
        angles = (0.0, 0.0, 0.0)
        name = m_preachers_bell_way_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 4 ]
    }
    {
        cell_id = 763
        pos = (8800.0, -219.0, -12300.0)
        angles = (0.0, 0.0, 0.0)
        name = m_preachers_bell_way_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 0 ]
    }
    {
        cell_id = 765
        pos = (8000.0, -186.7, -12100.0)
        angles = (0.0, 0.0, 0.0)
        name = m_preachers_bell_way_6
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 6 ]
    }
    {
        cell_id = 763
        pos = (8800.0, -215.1, -11950.0)
        angles = (0.0, 0.0, 0.0)
        name = m_preachers_bell_way_7
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 7 ]
    }
    {
        cell_id = 8661
        pos = (9150.0, -226.9, -11750.0)
        angles = (0.0, 0.0, 0.0)
        name = m_preachers_bell_way_8
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 10938
        pos = (9500.0, -259.3, -11700.0)
        angles = (0.0, -1.73, 0.0)
        name = m_preachers_bell_start
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 8661
        pos = (9350.0, -247.8, -11850.0)
        angles = (0.0, -0.72, 0.0)
        name = m_preachers_bell_preacher
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Preacher
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3295
        pos = (7600.0, -159.3, -12000.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_first_1
        class = pedestrian
        type = Ped_DodgeGang01_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 756
        pos = (7600.0, -183.6, -12300.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_first_2
        class = pedestrian
        type = Ped_DodgeGang01_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01_Rifle
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1231
        pos = (10200.0, -284.4, -10800.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_preachers_bell_first_3
        class = pedestrian
        type = Ped_DodgeGang02_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang02
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 11060
        pos = (10000.0, -275.8, -11000.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_preachers_bell_first_4
        class = pedestrian
        type = Ped_DodgeGang03_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang03
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3294
        pos = (7500.0, -149.0, -12000.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_rider_1
        class = pedestrian
        type = Ped_DodgeGang01_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3294
        pos = (7500.0, -149.0, -12000.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_horse_1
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
        cell_id = 3294
        pos = (7500.0, -159.2, -12250.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_rider_2
        class = pedestrian
        type = Ped_DodgeGang01_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01_Rifle
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3294
        pos = (7500.0, -159.2, -12250.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_horse_2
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
        cell_id = 3505
        pos = (7200.0, -101.9, -12000.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_rider_3
        class = pedestrian
        type = Ped_DodgeGang02_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang02
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3505
        pos = (7200.0, -101.9, -12000.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_horse_3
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
        cell_id = 3295
        pos = (7600.0, -159.3, -12000.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_last_1
        class = pedestrian
        type = Ped_DodgeGang01_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 756
        pos = (7600.0, -183.6, -12300.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_last_2
        class = pedestrian
        type = Ped_DodgeGang01_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01_Rifle
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1231
        pos = (10200.0, -284.4, -10800.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_preachers_bell_last_3
        class = pedestrian
        type = Ped_DodgeGang02_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang02
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 11060
        pos = (10000.0, -275.8, -11000.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_preachers_bell_last_4
        class = pedestrian
        type = Ped_DodgeGang03_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang03
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3294
        pos = (7300.0, -121.8, -12000.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_last_5
        class = pedestrian
        type = Ped_DodgeGang01_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 8883
        pos = (10300.0, -287.8, -10700.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_preachers_bell_last_6
        class = pedestrian
        type = Ped_DodgeGang01_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01_Rifle
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3294
        pos = (7300.0, -121.8, -12000.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_son
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_PreachersSon
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3294
        pos = (7300.0, -121.8, -12000.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_preachers_bell_son_horse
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
        cell_id = 8661
        pos = (9270.0, -233.9, -11780.0)
        angles = (0.0, 2.0, 0.0)
        name = m_preachers_bell_son_foot
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_PreachersSon
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
]
