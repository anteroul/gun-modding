// The way from Hoodoo's to the back of the hotel in Empire. The waypoints come first,
// since links counts nodes.
nodes = [
    {
        cell_id = 3586
        pos = (3020.0, -58.3, -3000.0)
        angles = (0.0, 0.0, 0.0)
        name = m_bad_debt_way_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 1 ]
    }
    {
        cell_id = 4160
        pos = (3080.0, -52.3, -3450.0)
        angles = (0.0, 0.0, 0.0)
        name = m_bad_debt_way_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 2 ]
    }
    {
        cell_id = 4301
        pos = (3480.0, -68.4, -4000.0)
        angles = (0.0, 0.0, 0.0)
        name = m_bad_debt_way_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 4169
        pos = (3080.0, -66.6, -2180.0)
        angles = (0.0, 0.0, 0.0)
        name = m_bad_debt_start
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 3762
        pos = (3380.0, -65.4, -3960.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_bad_debt_start_fight
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 4169
        pos = (2960.0, -66.1, -2250.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_bad_debt_gambler
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_DebtGambler
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3683
        pos = (3700.0, -67.9, -4000.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_bad_debt_shark
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_LoanShark
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3683
        pos = (3760.0, -82.7, -3920.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_bad_debt_man_1
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_DebtMan
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3683
        pos = (3760.0, -58.7, -4070.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_bad_debt_man_2
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_DebtMan
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3782
        pos = (4500.0, -109.0, -4120.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_bad_debt_late_1
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_DebtMan
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3782
        pos = (4600.0, -110.5, -4060.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_bad_debt_late_2
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_DebtMan
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3764
        pos = (2800.0, -24.6, -3920.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_bad_debt_late_3
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_DebtMan
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4934
        pos = (2900.0, -32.8, -4000.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_bad_debt_late_4
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_DebtMan
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
]
