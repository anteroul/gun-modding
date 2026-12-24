// Who stands where. The positions and cell_ids (navigation cells) are taken
// from nodes the shipped missions use on the same streets. The two sorted
// lists at the end must cover every node, ordered by name checksum
// (`gun checksum <name>`), or the game can't find nodes by name.
m_test_NodeArray = [
    {
        pos = (57025.813, -1162.3583, -10865.035)
        angles = (0.0, 0.0, 0.0)
        name = m_test_geo_required
        class = levelgeometry
        collisionmode = Geometry
    }
    {
        pos = (56756.766, -1149.0093, -9875.887)
        angles = (0.0, 0.0, 0.0)
        name = m_test_Box01
        class = levelgeometry
        createdatstart
        collisionmode = Geometry
    }
    {
        cell_id = 6907
        pos = (55001.023, -1188.793, -9505.079)
        angles = (0.0, 3.1, 0.0)
        name = m_test_trg_start
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 6907
        pos = (54957.367, -1206.0543, -9527.714)
        angles = (0.0, 3.1, 0.0)
        name = m_test_trg_bat
        class = pedestrian
        type = Ped_Bat_Masterson
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_BatMasterson
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 6245
        pos = (54855.453, -1203.3595, -10109.718)
        angles = (0.0, 0.0, 0.0)
        name = m_test_trg_w1_01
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
        cell_id = 6901
        pos = (54696.215, -1198.3313, -10255.758)
        angles = (0.0, 0.0, 0.0)
        name = m_test_trg_w1_02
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
        cell_id = 6184
        pos = (55258.28, -1202.6243, -10257.252)
        angles = (0.0, 0.0, 0.0)
        name = m_test_trg_w1_03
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
        cell_id = 6182
        pos = (55258.957, -1202.6243, -10414.004)
        angles = (0.0, 0.0, 0.0)
        name = m_test_trg_w1_04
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
        cell_id = 10758
        pos = (54769.453, -1202.0032, -10766.093)
        angles = (0.0, 0.0, 0.0)
        name = m_test_trg_w2_01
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
        cell_id = 10758
        pos = (54855.453, -1203.3595, -10925.791)
        angles = (0.0, 0.0, 0.0)
        name = m_test_trg_w2_02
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
        cell_id = 6399
        pos = (54983.184, -1207.5438, -11012.594)
        angles = (0.0, 0.0, 0.0)
        name = m_test_trg_w2_03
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
        cell_id = 6766
        pos = (55699.79, -1206.0543, -10531.988)
        angles = (0.0, -1.5, 0.0)
        name = m_test_trg_w2_04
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
        cell_id = 6762
        pos = (55837.297, -1206.0543, -10507.407)
        angles = (0.0, -1.5, 0.0)
        name = m_test_trg_w2_05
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
        cell_id = 6399
        pos = (54840.73, -1202.3627, -11256.719)
        angles = (0.0, 0.0, 0.0)
        name = m_test_trg_w3_01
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
        cell_id = 6462
        pos = (54724.676, -1206.6816, -11858.682)
        angles = (0.0, 0.0, 0.0)
        name = m_test_trg_w3_02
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
        cell_id = 6398
        pos = (54832.836, -1203.3595, -11769.553)
        angles = (0.0, 0.0, 0.0)
        name = m_test_trg_w3_boss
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
]
m_test_NodeArray_SortedNames = [
    m_test_trg_w1_04
    m_test_trg_w2_04
    m_test_trg_w2_05
    m_test_trg_w2_01
    m_test_trg_w1_01
    m_test_trg_w3_02
    m_test_trg_bat
    m_test_Box01
    m_test_trg_w2_03
    m_test_trg_w1_03
    m_test_trg_w1_02
    m_test_trg_w2_02
    m_test_trg_w3_boss
    m_test_trg_start
    m_test_geo_required
    m_test_trg_w3_01
]
m_test_NodeArray_SortedIndices = [
    7
    11
    12
    8
    4
    14
    3
    1
    10
    6
    5
    9
    15
    2
    0
    13
]
