// The Empire bank, the road behind it and the way over the bridge. The waypoints come
// first, since links counts nodes.
nodes = [
    {
        cell_id = 4091
        pos = (5300.0, -126.2, -2620.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_way_01
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 1 ]
    }
    {
        cell_id = 4091
        pos = (5500.0, -118.1, -2620.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_way_02
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 2 ]
    }
    {
        cell_id = 4089
        pos = (6140.0, -149.6, -2540.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_way_03
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 3 ]
    }
    {
        cell_id = 3894
        pos = (6780.0, -149.1, -2580.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_way_04
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 4 ]
    }
    {
        cell_id = 3890
        pos = (7420.0, -117.4, -2820.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_way_05
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 5 ]
    }
    {
        cell_id = 3895
        pos = (8020.0, -85.9, -3380.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_way_06
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 6 ]
    }
    {
        cell_id = 3645
        pos = (8620.0, -70.3, -4020.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_way_07
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 7 ]
    }
    {
        cell_id = 4493
        pos = (8540.0, -127.0, -4660.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_way_08
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 8 ]
    }
    {
        cell_id = 3630
        pos = (8260.0, -175.3, -5300.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_way_09
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 3528
        pos = (4120.0, -97.3, -2230.0)
        angles = (0.0, 0.79, 0.0)
        name = m_empire_bank_start
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 10519
        pos = (4380.0, -94.1, -1700.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_empire_bank_start_guards
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 4050
        pos = (4960.0, -124.4, -2150.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_empire_bank_start_ride
        class = restart
        type = player1
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 10519
        pos = (4400.0, -91.5, -1800.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_hall
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 3630
        pos = (8220.0, -177.4, -5240.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_end
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 3556
        pos = (4540.0, -965.0, -1660.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_charge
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
        cell_id = 3556
        pos = (4460.0, -101.0, -1500.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_empire_bank_teller
        class = pedestrian
        type = Ped_GenericMale
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Teller
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3556
        pos = (4460.0, -95.0, -1590.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_soapy
        class = pedestrian
        type = Ped_Soapy
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Soapy_Fingers
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3557
        pos = (4330.0, -87.9, -1980.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_guard_1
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
        cell_id = 10517
        pos = (4660.0, -88.5, -2040.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_guard_2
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
        cell_id = 3541
        pos = (4180.0, -92.4, -2160.0)
        angles = (0.0, 0.79, 0.0)
        name = m_empire_bank_guard_3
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
        cell_id = 3538
        pos = (4120.0, -88.9, -2060.0)
        angles = (0.0, 0.79, 0.0)
        name = m_empire_bank_guard_4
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
        cell_id = 3535
        pos = (4080.0, -96.9, -2200.0)
        angles = (0.0, 0.79, 0.0)
        name = m_empire_bank_more_1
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
        cell_id = 3533
        pos = (4000.0, -92.5, -2250.0)
        angles = (0.0, 0.79, 0.0)
        name = m_empire_bank_more_2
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
        cell_id = 3535
        pos = (3950.0, -92.4, -2100.0)
        angles = (0.0, 0.79, 0.0)
        name = m_empire_bank_more_3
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
        cell_id = 3535
        pos = (3880.0, -88.3, -2200.0)
        angles = (0.0, 0.79, 0.0)
        name = m_empire_bank_more_4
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
        cell_id = 3535
        pos = (3800.0, -85.4, -2150.0)
        angles = (0.0, 0.79, 0.0)
        name = m_empire_bank_more_5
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
        cell_id = 4037
        pos = (4960.0, -114.5, -2300.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_empire_bank_chavez
        class = pedestrian
        type = Ped_Chavez
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Chavez
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4037
        pos = (4960.0, -114.5, -2300.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_empire_bank_chavez_horse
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
        cell_id = 3528
        pos = (4200.0, -95.7, -2350.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_empire_bank_rider_1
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
        cell_id = 3528
        pos = (4200.0, -95.7, -2350.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_empire_bank_horse_1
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
        cell_id = 3531
        pos = (4100.0, -93.7, -2300.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_empire_bank_rider_2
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
        cell_id = 3531
        pos = (4100.0, -93.7, -2300.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_empire_bank_horse_2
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
        cell_id = 4375
        pos = (4000.0, -90.1, -2350.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_empire_bank_rider_3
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
        cell_id = 4375
        pos = (4000.0, -90.1, -2350.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_empire_bank_horse_3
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
        cell_id = 4492
        pos = (8660.0, -94.5, -4220.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_empire_bank_block_1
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
        cell_id = 4493
        pos = (8560.0, -116.6, -4500.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_empire_bank_block_2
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
        cell_id = 3630
        pos = (8300.0, -173.6, -5320.0)
        angles = (0.0, -0.79, 0.0)
        name = m_empire_bank_chavez_end
        class = pedestrian
        type = Ped_Chavez
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Chavez
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 3630
        pos = (8180.0, -177.9, -5340.0)
        angles = (0.0, 0.4, 0.0)
        name = m_empire_bank_soapy_end
        class = pedestrian
        type = Ped_Soapy
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Soapy_Fingers
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (4540.0, -964.0, -1617.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_safe
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4540.0, -964.0, -1617.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_inside
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4540.0, -964.0, -1617.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_door
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4540.0, -964.0, -1617.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_front
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4540.0, -964.0, -1617.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_dial
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        cell_id = 3556
        pos = (4604.0, -65.0, -1650.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_down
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
        cell_id = 3556
        pos = (4610.0, -950.0, -1965.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_up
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
        pos = (4540.0, -997.0, -1930.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_cellar
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        pos = (4540.0, -101.0, -1690.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_empire_bank_hall_back
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        pos = (10800.0, -335.0, -4900.0)
        angles = (0.0, -2.2, 0.0)
        name = m_empire_bank_out
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        pos = (4540.0, -930.0, -1830.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_cellar_floor
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4540.0, -930.0, -1830.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_cellar_walls
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4540.0, -930.0, -1830.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_cellar_ceiling
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4540.0, -930.0, -1830.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_cellar_steps
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4540.0, -930.0, -1830.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_cellar_door
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4540.0, -930.0, -1830.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_cellar_crates
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4540.0, -930.0, -1830.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_cellar_barrels
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4540.0, -930.0, -1830.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_cellar_lids
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4540.0, -930.0, -1830.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_cellar_lamps
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
    {
        pos = (4622.0, -60.0, -1650.0)
        angles = (0.0, 0.0, 0.0)
        name = m_empire_bank_hall_door
        class = levelgeometry
        collisionmode = Geometry
        createdatstart
    }
]
