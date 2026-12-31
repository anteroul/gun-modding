// The yard of Magruder's old mine. outhouse.py makes the outhouse.
nodes = [
    {
        cell_id = 2074
        pos = (22582.0, -287.7, -22183.0)
        angles = (0.0, 0.0, 0.0)
        name = m_outhouse_way_door_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 2074
        pos = (22582.0, -287.7, -22217.0)
        angles = (0.0, 0.0, 0.0)
        name = m_outhouse_way_door_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 2272
        pos = (23350.0, -286.8, -22180.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_outhouse_start
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 2074
        pos = (22760.0, -287.7, -22200.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_outhouse_start_door
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 2074
        pos = (22650.0, -287.7, -22140.0)
        angles = (0.0, -2.0446, 0.0)
        name = m_outhouse_first_1
        Extra_Anims = animload_afterword_kick
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MapBuyer
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2074
        pos = (22650.0, -287.7, -22262.0)
        angles = (0.0, -1.0835, 0.0)
        name = m_outhouse_first_2
        Extra_Anims = animload_afterword_kick
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MapMiner
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2081
        pos = (22640.0, -287.6, -22860.0)
        angles = (0.0, -0.1607, 0.0)
        name = m_outhouse_second_1
        Extra_Anims = animload_afterword_kick
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MapBuyer
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2093
        pos = (22620.0, -287.5, -22930.0)
        angles = (0.0, -0.1186, 0.0)
        name = m_outhouse_second_2
        Extra_Anims = animload_afterword_kick
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MapMiner
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 5514
        pos = (24400.0, -287.7, -21620.0)
        angles = (0.0, -1.8720, 0.0)
        name = m_outhouse_second_3
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MapBuyer
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1967
        pos = (24400.0, -287.7, -21500.0)
        angles = (0.0, -1.9295, 0.0)
        name = m_outhouse_second_4
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MapShotgun
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2254
        pos = (22650.0, -287.7, -21500.0)
        angles = (0.0, -2.9760, 0.0)
        name = m_outhouse_third_1
        Extra_Anims = animload_afterword_kick
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MapMiner
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2118
        pos = (22560.0, -287.7, -21500.0)
        angles = (0.0, -3.1030, 0.0)
        name = m_outhouse_third_2
        Extra_Anims = animload_afterword_kick
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MapBuyer
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2081
        pos = (22640.0, -287.6, -22860.0)
        angles = (0.0, -0.1607, 0.0)
        name = m_outhouse_third_3
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MapShotgun
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 5514
        pos = (24400.0, -287.7, -21620.0)
        angles = (0.0, -1.8720, 0.0)
        name = m_outhouse_third_4
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MapBuyer
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1967
        pos = (24400.0, -287.7, -21500.0)
        angles = (0.0, -1.9295, 0.0)
        name = m_outhouse_big
        Extra_Anims = animload_afterword_kick
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_MapBig
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2074
        pos = (22510.0, -280.0, -22200.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_outhouse_finch
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Finch
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (22503.0, -289.0, -22200.0)
        angles = (0.0, 0.0, 0.0)
        name = m_outhouse_walls
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (22503.0, -289.0, -22200.0)
        angles = (0.0, 0.0, 0.0)
        name = m_outhouse_inside
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (22503.0, -289.0, -22200.0)
        angles = (0.0, 0.0, 0.0)
        name = m_outhouse_roof
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (22503.0, -289.0, -22200.0)
        angles = (0.0, 0.0, 0.0)
        name = m_outhouse_door
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (22503.0, -289.0, -22200.0)
        angles = (0.0, 0.0, 0.0)
        name = m_outhouse_door_open
        class = levelgeometry
        collisionmode = Geometry
    }
]
