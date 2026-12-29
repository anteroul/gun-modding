// The gallows in Dodge, and the way from there to the water tower. The waypoints come
// first, since links counts nodes. The ropes have the names they have in the Soapy mission
// (m_ss), whose geometry they are.
nodes = [
    {
        cell_id = 6349
        pos = (53152.0, -1195.7, -8848.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_01
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 1 ]
    }
    {
        cell_id = 6396
        pos = (53420.0, -1195.8, -8993.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_02
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 2 ]
    }
    {
        cell_id = 6891
        pos = (53527.0, -1195.7, -9020.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_03
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 3 ]
    }
    {
        cell_id = 6891
        pos = (53530.0, -1195.8, -9399.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_04
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 4 ]
    }
    {
        cell_id = 6891
        pos = (53462.0, -1195.9, -9481.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_05
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 5 ]
    }
    {
        cell_id = 6891
        pos = (53301.0, -1196.0, -9587.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_06
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 6 ]
    }
    {
        cell_id = 8448
        pos = (53008.0, -1196.3, -9729.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_07
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 7 ]
    }
    {
        cell_id = 8445
        pos = (52504.0, -1196.2, -9924.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_08
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 8 ]
    }
    {
        cell_id = 6879
        pos = (52343.0, -1197.2, -9887.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_09
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 9 ]
    }
    {
        cell_id = 6876
        pos = (51897.0, -1199.8, -9726.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_10
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 10 ]
    }
    {
        cell_id = 6874
        pos = (51840.0, -1198.8, -9512.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_11
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 11 ]
    }
    {
        cell_id = 6869
        pos = (51631.0, -1197.7, -9328.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_12
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 12 ]
    }
    {
        cell_id = 6867
        pos = (51368.0, -1196.7, -9118.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_13
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 13 ]
    }
    {
        cell_id = 6865
        pos = (51150.0, -1197.8, -9300.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_14
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 14 ]
    }
    {
        cell_id = 6284
        pos = (51139.0, -1203.3, -10403.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_way_15
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 6650
        pos = (51055.5, -826.4619, -10531.581)
        angles = (0.0, 0.698132, 0.0)
        name = m_wrong_man_start
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        pos = (51282.063, -832.1515, -10531.483)
        angles = (0.0, -1.540454, 0.0)
        name = m_wrong_man_ammo
        class = gameobject
        type = Ammo_Sharpshooter_Infinite
        createdatstart
        profile = Collectable_Ammo_Sharpshooter_Infinite
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 6297
        pos = (53116.676, -1098.426, -8783.857)
        angles = (0.0, 3.141593, 0.0)
        name = m_wrong_man_barber
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_WrongMan
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        name = M_SS_Rope_shot_trigger
        pos = (53118.008, -1006.4048, -8782.243)
        angles = (0.0, 3.141593, 0.0)
        class = levelobject
        type = normal
        AbsentInNetGames
        desirabletarget
        collisionmode = shootable
        suspenddistance = 0
        lod_dist1 = 200
        lod_dist2 = 201
        triggerscript = wrong_man_rope_hit
    }
    {
        name = M_SS_Rope_loose
        pos = (53086.8, -979.6087, -8784.364)
        angles = (0.0, 0.0, 0.0)
        class = levelgeometry
        collisionmode = Geometry
    }
    {
        name = M_SS_Rope_tight
        pos = (53117.973, -1006.4048, -8782.243)
        angles = (0.0, 3.141592, 0.0)
        class = levelobject
        type = normal
        collisionmode = Geometry
        suspenddistance = 0
        lod_dist1 = 200
        lod_dist2 = 201
    }
    {
        name = M_SS_Rope_shot
        pos = (53086.81, -979.6106, -8784.395)
        angles = (0.0, 0.0, 0.0)
        class = levelgeometry
        collisionmode = Geometry
    }
    {
        cell_id = 6298
        pos = (53250.254, -1094.4835, -8737.278)
        angles = (0.0, 2.96706, 0.0)
        name = m_wrong_man_hang_1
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
        cell_id = 6396
        pos = (53281.0, -1195.8, -9080.0)
        angles = (0.0, -0.17, 0.0)
        name = m_wrong_man_hang_2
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
        cell_id = 6529
        pos = (52983.0, -1195.7, -8955.0)
        angles = (0.0, 0.5, 0.0)
        name = m_wrong_man_hang_3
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
        cell_id = 6261
        pos = (52983.0, -1195.7, -8865.0)
        angles = (0.0, 1.0, 0.0)
        name = m_wrong_man_hang_4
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
        cell_id = 6241
        pos = (54499.0, -1197.7, -8940.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_chase_1
        class = pedestrian
        type = Ped_DodgeGang01
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01_Fist
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 6237
        pos = (54554.0, -1197.9, -8940.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_chase_2
        class = pedestrian
        type = Ped_DodgeGang01
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01_Fist
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 6237
        pos = (54615.0, -1198.2, -8942.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_chase_3
        class = pedestrian
        type = Ped_DodgeGang01
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01_Fist
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 6229
        pos = (53593.0, -1195.7, -8370.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_chase_4
        class = pedestrian
        type = Ped_DodgeGang01
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01_Fist
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 6233
        pos = (53635.0, -1195.7, -8367.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_chase_5
        class = pedestrian
        type = Ped_DodgeGang01
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01_Fist
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 6233
        pos = (53684.0, -1195.7, -8370.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_chase_6
        class = pedestrian
        type = Ped_DodgeGang01
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_RedGang01_Fist
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 6132
        pos = (52337.0, -1196.9, -10516.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_chase_7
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
        cell_id = 6132
        pos = (52336.0, -1196.9, -10556.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_chase_8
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
        cell_id = 6132
        pos = (52336.0, -1196.9, -10599.0)
        angles = (0.0, 0.0, 0.0)
        name = m_wrong_man_chase_9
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
    // The two ladders of the tower. Dodge has them to look at only: what makes them climbable
    // is the Soapy mission's.
    {
        cell_id = 6629
        pos = (50936.875, -1216.3303, -11033.851)
        angles = (0.0, -1.570796, 0.0)
        name = m_wrong_man_ladder_1_bottom
        class = climbingnode
        type = ladder
        createdatstart
    }
    {
        cell_id = 6629
        pos = (50936.875, -991.3303, -11033.851)
        angles = (0.0, -1.570796, 0.0)
        name = m_wrong_man_ladder_1_top
        class = climbingnode
        type = ladder
        createdatstart
        links = [ 35 ]
    }
    {
        cell_id = 6639
        pos = (50931.363, -991.33026, -10619.838)
        angles = (0.0, 1.570796, 0.0)
        name = m_wrong_man_ladder_2_bottom
        class = climbingnode
        type = ladder
        createdatstart
    }
    {
        cell_id = 6639
        pos = (50931.363, -826.3303, -10619.838)
        angles = (0.0, 1.570796, 0.0)
        name = m_wrong_man_ladder_2_top
        class = climbingnode
        type = ladder
        createdatstart
        links = [ 37 ]
    }
    // Two invisible things in the Soapy mission's geometry: a wall in front of the upper
    // ladder, and one that catches bullets by the lever. Geometry without a node is always
    // there. With one that isn't createdatstart it stays away.
    {
        name = M_SS_TRG_LadderBlocker
        pos = (51019.21, -844.10516, -10601.512)
        angles = (0.0, 0.0, 0.0)
        class = levelgeometry
        collisionmode = Geometry
    }
    {
        name = M_SS_TRG_IsShotCollision
        pos = (53251.215, -1097.2015, -8740.133)
        angles = (0.0, 0.0, 0.0)
        class = levelobject
        type = normal
        AbsentInNetGames
        collisionmode = shootable
        suspenddistance = 0
        lod_dist1 = 200
        lod_dist2 = 201
    }
]
