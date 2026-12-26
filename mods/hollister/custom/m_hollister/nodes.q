// Who stands where. The positions and cell_ids (navigation cells) are those of
// nodes the game itself has in West Empire. Colton is in the middle of the fenced
// square; Hollister comes over the bridge in the east, from the streets in the
// north and south, and from the two alleys in the west.
nodes = [
    {
        cell_id = 4400
        pos = (3529, -87, -2494)
        angles = (0.0, 1.56, 0.0)
        name = m_hollister_start
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 3525
        pos = (4777, -114, -2477)
        angles = (0.0, -1.58, 0.0)
        name = m_hollister_01
        class = pedestrian
        type = Ped_HollisterRunner
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_HollisterRunner
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3758
        pos = (3450, -70, -3538)
        angles = (0.0, 0.08, 0.0)
        name = m_hollister_02
        class = pedestrian
        type = Ped_HollisterRunner
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_HollisterRunner
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3955
        pos = (3090, -86, -1662)
        angles = (0.0, 2.66, 0.0)
        name = m_hollister_03
        class = pedestrian
        type = Ped_HollisterRunner
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_HollisterRunner
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3956
        pos = (2447, -67, -1763)
        angles = (0.0, 2.16, 0.0)
        name = m_hollister_04
        class = pedestrian
        type = Ped_HollisterRunner
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_HollisterRunner
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4160
        pos = (2767, -60, -3193)
        angles = (0.0, 0.83, 0.0)
        name = m_hollister_05
        class = pedestrian
        type = Ped_HollisterRunner
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_HollisterRunner
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
]
