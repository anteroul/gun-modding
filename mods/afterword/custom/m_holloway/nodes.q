// Places in and around the fort. The cannons stand where the fort mission (m_af) has
// them, and the boats of that mission are the models for these.
nodes = [
    {
        cell_id = 181
        pos = (46789.0, -275.5, -28319.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_holloway_at_tower_1
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 195
        pos = (46790.0, -282.0, -29600.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_holloway_at_tower_2
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 1612
        pos = (45900.0, -441.0, -28900.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_holloway_at_yard
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 167
        pos = (46913.85, -288.08, -28234.86)
        angles = (0.0, 1.5882, 0.0)
        name = m_holloway_cannon_1
        class = gameobject
        type = cannon_large
        profile = Object_CannonLarge01
        createdatstart
        UseObstacleRadius
        fixed_weapon
        obstacleradius = 40.0
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 167
        pos = (46913.85, -288.08, -28234.86)
        angles = (0.0, 1.5882, 0.0)
        name = m_holloway_cannon_1_area_node
        class = areanode
        type = fixed_weapon
        createdatstart
        RenderToViewport
        SelectRenderOnly
        action = ANA_Firing_LargeCannon
        links = [ 3 ]
    }
    {
        cell_id = 5633
        pos = (46903.6, -288.08, -29682.3)
        angles = (0.0, 1.5882, 0.0)
        name = m_holloway_cannon_2
        class = gameobject
        type = cannon_large
        profile = Object_CannonLarge01
        createdatstart
        UseObstacleRadius
        fixed_weapon
        obstacleradius = 40.0
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 5633
        pos = (46903.6, -288.08, -29682.3)
        angles = (0.0, 1.5882, 0.0)
        name = m_holloway_cannon_2_area_node
        class = areanode
        type = fixed_weapon
        createdatstart
        RenderToViewport
        SelectRenderOnly
        action = ANA_Firing_LargeCannon
        links = [ 5 ]
    }
    {
        cell_id = 166
        pos = (46890.0, -291.0, -28150.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_holloway_fad
        class = pedestrian
        type = Ped_Blackfoot_FightsAtDawn
        profile = Ped_FightsAtDawn
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 165
        pos = (46890.0, -291.0, -28325.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_holloway_brave_1
        class = pedestrian
        type = Ped_Blackfoot_1_Friendly
        profile = Ped_Blackfoot_2_Friendly
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 198
        pos = (46880.0, -296.0, -29765.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_holloway_brave_2
        class = pedestrian
        type = Ped_Blackfoot_1_Friendly
        profile = Ped_Blackfoot_1_Friendly
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 194
        pos = (46880.0, -296.0, -29598.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_holloway_brave_3
        class = pedestrian
        type = Ped_Blackfoot_1_Friendly
        profile = Ped_Blackfoot_2_Friendly
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1847
        pos = (46230.0, -447.07, -28760.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_fad_yard
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 111
        pos = (46140.0, -439.72, -29050.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_brave_yard_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 112
        pos = (46160.0, -439.41, -28980.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_brave_yard_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 1847
        pos = (46180.0, -443.01, -28820.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_brave_yard_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 9173
        pos = (51500.0, -1085.36, -26740.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_rider_1
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9882
        pos = (51530.0, -1088.98, -26780.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_horse_1
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 9302
        pos = (51156.88, -1046.5, -26879.73)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_rider_2
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9302
        pos = (51156.88, -1046.5, -26879.73)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_horse_2
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 9302
        pos = (51330.0, -1056.09, -26740.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_rider_3
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9302
        pos = (51360.0, -1069.75, -26780.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_horse_3
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 9303
        pos = (51330.0, -1064.26, -26610.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_rider_4
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9303
        pos = (51360.0, -1064.91, -26650.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_horse_4
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 9303
        pos = (51160.0, -1033.85, -26740.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_rider_5
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9302
        pos = (51190.0, -1034.69, -26780.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_horse_5
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 9303
        pos = (51160.0, -1043.58, -26610.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_rider_6
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9303
        pos = (51190.0, -1044.24, -26650.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_horse_6
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 9303
        pos = (50990.0, -1013.17, -26740.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_rider_7
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9303
        pos = (51020.0, -1013.83, -26780.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_horse_7
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 9303
        pos = (50990.0, -1022.9, -26610.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_rider_8
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 9303
        pos = (51020.0, -1023.56, -26650.0)
        angles = (0.0, -2.6, 0.0)
        name = m_holloway_horse_8
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 1425
        pos = (47900.0, -698.27, -29250.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_captain
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Holloway
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1425
        pos = (47930.0, -708.44, -29200.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_captain_horse
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 1425
        pos = (48050.0, -698.56, -29330.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_guard_1
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1425
        pos = (48080.0, -705.66, -29300.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_guard_horse_1
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 1425
        pos = (48050.0, -712.35, -29240.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_guard_2
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1425
        pos = (48080.0, -719.45, -29210.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_guard_horse_2
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 1431
        pos = (48180.0, -720.23, -29330.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_guard_3
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1431
        pos = (48210.0, -725.79, -29300.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_guard_horse_3
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 1425
        pos = (48180.0, -723.22, -29240.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_guard_4
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1425
        pos = (48210.0, -730.32, -29210.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_guard_horse_4
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 1432
        pos = (48310.0, -743.8, -29330.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_guard_5
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1432
        pos = (48340.0, -747.81, -29300.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_guard_horse_5
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 1432
        pos = (48310.0, -743.66, -29240.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_guard_6
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1432
        pos = (48340.0, -747.67, -29210.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_guard_horse_6
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 1713
        pos = (47200.0, -582.85, -29160.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_siege_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 46 ]
    }
    {
        cell_id = 1717
        pos = (47180.0, -590.27, -28700.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_siege_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 47 ]
    }
    {
        cell_id = 1713
        pos = (47420.0, -646.52, -28560.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_siege_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 48 ]
    }
    {
        cell_id = 1713
        pos = (47620.0, -638.44, -28850.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_siege_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 49 ]
    }
    {
        cell_id = 1712
        pos = (47480.0, -603.02, -29260.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_siege_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 45 ]
    }
    {
        cell_id = 9303
        pos = (50990.0, -1024.85, -26584.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 51 ]
    }
    {
        cell_id = 10621
        pos = (50418.0, -995.0, -26947.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 52 ]
    }
    {
        cell_id = 10658
        pos = (49927.0, -1090.14, -27189.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 53 ]
    }
    {
        cell_id = 10653
        pos = (49851.0, -1077.28, -27423.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 54 ]
    }
    {
        cell_id = 10629
        pos = (50200.0, -1057.13, -27480.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 55 ]
    }
    {
        cell_id = 10704
        pos = (50190.0, -1084.91, -27804.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_6
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 56 ]
    }
    {
        cell_id = 10665
        pos = (50474.0, -1077.97, -27850.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_7
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 57 ]
    }
    {
        cell_id = 10670
        pos = (50650.0, -1086.08, -28250.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_8
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 58 ]
    }
    {
        cell_id = 10688
        pos = (50600.0, -1136.22, -28640.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_9
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 59 ]
    }
    {
        cell_id = 10627
        pos = (50500.0, -1171.86, -28973.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_10
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 60 ]
    }
    {
        cell_id = 1694
        pos = (50118.0, -1121.91, -29149.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_11
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 61 ]
    }
    {
        cell_id = 1685
        pos = (49926.0, -1023.88, -29365.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_12
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 62 ]
    }
    {
        cell_id = 1728
        pos = (49565.0, -953.14, -29340.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_13
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 63 ]
    }
    {
        cell_id = 1423
        pos = (49278.0, -903.24, -29250.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_14
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 64 ]
    }
    {
        cell_id = 1424
        pos = (48827.0, -812.65, -29330.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_15
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 65 ]
    }
    {
        cell_id = 1432
        pos = (48400.0, -755.92, -29300.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_16
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 66 ]
    }
    {
        cell_id = 1425
        pos = (47875.0, -680.4, -29353.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_a_17
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 45 ]
    }
    {
        cell_id = 9303
        pos = (51100.0, -1029.55, -26700.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 68 ]
    }
    {
        cell_id = 10623
        pos = (50485.0, -993.69, -26700.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 69 ]
    }
    {
        cell_id = 10658
        pos = (49927.0, -1090.14, -27189.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 70 ]
    }
    {
        cell_id = 10654
        pos = (49900.0, -1069.55, -27380.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 71 ]
    }
    {
        cell_id = 10701
        pos = (50230.0, -1069.91, -27550.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 72 ]
    }
    {
        cell_id = 10663
        pos = (50300.0, -1080.64, -27800.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_6
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 73 ]
    }
    {
        cell_id = 10666
        pos = (50620.0, -1078.48, -28000.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_7
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 74 ]
    }
    {
        cell_id = 10684
        pos = (50700.0, -1098.28, -28400.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_8
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 75 ]
    }
    {
        cell_id = 10624
        pos = (50650.0, -1143.51, -28769.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_9
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 76 ]
    }
    {
        cell_id = 10628
        pos = (50430.0, -1191.03, -29100.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_10
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 77 ]
    }
    {
        cell_id = 1689
        pos = (50140.0, -1100.46, -29229.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_11
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 78 ]
    }
    {
        cell_id = 1779
        pos = (49872.0, -1012.85, -29384.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_12
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 79 ]
    }
    {
        cell_id = 1683
        pos = (49506.0, -967.76, -29260.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_13
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 80 ]
    }
    {
        cell_id = 1423
        pos = (49260.0, -898.67, -29200.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_14
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 81 ]
    }
    {
        cell_id = 1424
        pos = (48827.0, -813.4, -29280.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_15
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 82 ]
    }
    {
        cell_id = 1432
        pos = (48400.0, -755.83, -29240.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_16
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 83 ]
    }
    {
        cell_id = 1704
        pos = (47861.0, -699.4, -29182.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_b_17
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 47 ]
    }
    {
        cell_id = 1713
        pos = (47500.0, -613.76, -29050.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_in_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 85 ]
    }
    {
        cell_id = 1828
        pos = (47080.0, -553.97, -28930.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_in_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 86 ]
    }
    {
        cell_id = 1829
        pos = (46650.0, -458.31, -28880.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_in_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 87 ]
    }
    {
        cell_id = 1846
        pos = (46300.0, -446.27, -28850.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_in_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 88 ]
    }
    {
        cell_id = 1612
        pos = (45950.0, -441.26, -28800.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_in_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 89 ]
    }
    {
        cell_id = 108
        pos = (45800.0, -441.0, -29000.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_in_6
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 90 ]
    }
    {
        cell_id = 110
        pos = (45950.0, -441.08, -29200.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_in_7
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 91 ]
    }
    {
        cell_id = 112
        pos = (46250.0, -438.76, -29150.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_in_8
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 86 ]
    }
    {
        cell_id = 1432
        pos = (48400.0, -755.83, -29240.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_away_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 93 ]
    }
    {
        cell_id = 1424
        pos = (48827.0, -813.4, -29280.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_away_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 94 ]
    }
    {
        cell_id = 1423
        pos = (49260.0, -898.67, -29200.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_away_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 95 ]
    }
    {
        cell_id = 1683
        pos = (49506.0, -967.76, -29260.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_away_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 96 ]
    }
    {
        cell_id = 1779
        pos = (49872.0, -1012.85, -29384.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_away_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 1828
        pos = (47060.0, -549.36, -28900.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_gate
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (47050.0, -520.0, -28700.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_target_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (47050.0, -520.0, -29120.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_target_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (47060.0, -380.0, -29500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_target_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (53250.0, -1207.0, -30500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_1_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 102 ]
    }
    {
        pos = (52500.0, -1207.0, -30950.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_1_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 103 ]
    }
    {
        pos = (51700.0, -1207.0, -30950.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_1_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 104 ]
    }
    {
        pos = (50700.0, -1207.0, -30700.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_1_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 105 ]
    }
    {
        pos = (49850.0, -1207.0, -30420.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_1_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 1735
        pos = (49800.0, -983.27, -30160.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_land_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (53400.0, -1207.0, -29950.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_canoe_1
        class = gameobject
        type = Canoe
        profile = Veh_canoe
        locatable
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 450
    }
    {
        cell_id = 1735
        pos = (49800.0, -983.27, -30160.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_11
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1735
        pos = (49830.0, -991.46, -30160.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_12
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1735
        pos = (49860.0, -999.65, -30160.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_13
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (53450.0, -1207.0, -30550.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_2_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 112 ]
    }
    {
        pos = (52600.0, -1207.0, -31150.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_2_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 113 ]
    }
    {
        pos = (51800.0, -1207.0, -31150.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_2_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 114 ]
    }
    {
        pos = (50800.0, -1207.0, -30900.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_2_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 115 ]
    }
    {
        pos = (50150.0, -1207.0, -30300.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_2_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 1735
        pos = (50090.0, -1043.76, -30080.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_land_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (53700.0, -1207.0, -29850.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_canoe_2
        class = gameobject
        type = Canoe
        profile = Veh_canoe
        locatable
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 450
    }
    {
        cell_id = 1735
        pos = (50090.0, -1043.76, -30080.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_21
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1735
        pos = (50120.0, -1051.94, -30080.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_22
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1735
        pos = (50150.0, -1060.13, -30080.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_23
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (53250.0, -1207.0, -30450.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_3_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 122 ]
    }
    {
        pos = (52500.0, -1207.0, -30800.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_3_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 123 ]
    }
    {
        pos = (51800.0, -1207.0, -30800.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_3_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 124 ]
    }
    {
        pos = (51000.0, -1207.0, -30600.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_3_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 125 ]
    }
    {
        pos = (50420.0, -1207.0, -30180.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_3_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 1735
        pos = (50380.0, -1094.9, -29960.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_land_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (53400.0, -1207.0, -29600.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_canoe_3
        class = gameobject
        type = Canoe
        profile = Veh_canoe
        locatable
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 450
    }
    {
        cell_id = 1735
        pos = (50380.0, -1094.9, -29960.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_31
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1735
        pos = (50410.0, -1103.09, -29960.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_32
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1735
        pos = (50440.0, -1111.28, -29960.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_33
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (53500.0, -1207.0, -30600.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_4_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 132 ]
    }
    {
        pos = (52600.0, -1207.0, -31300.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_4_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 133 ]
    }
    {
        pos = (51000.0, -1207.0, -31300.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_4_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 134 ]
    }
    {
        pos = (49800.0, -1207.0, -30950.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_4_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 135 ]
    }
    {
        pos = (48950.0, -1207.0, -30350.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_4_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 136 ]
    }
    {
        pos = (48780.0, -1207.0, -29700.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_4_6
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 137 ]
    }
    {
        pos = (48800.0, -1207.0, -28950.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_4_7
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 138 ]
    }
    {
        pos = (48920.0, -1207.0, -28560.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_4_8
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 1421
        pos = (49090.0, -997.69, -28560.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_land_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (53700.0, -1207.0, -29500.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_canoe_4
        class = gameobject
        type = Canoe
        profile = Veh_canoe
        locatable
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 450
    }
    {
        cell_id = 1421
        pos = (49090.0, -997.69, -28560.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_41
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 1421
        pos = (49120.0, -1007.04, -28560.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_42
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4958
        pos = (49150.0, -1017.23, -28560.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_43
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (53350.0, -1207.0, -30550.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_5_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 145 ]
    }
    {
        pos = (52500.0, -1207.0, -31400.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_5_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 146 ]
    }
    {
        pos = (51000.0, -1207.0, -31500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_5_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 147 ]
    }
    {
        pos = (49700.0, -1207.0, -31100.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_5_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 148 ]
    }
    {
        pos = (48900.0, -1207.0, -30450.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_5_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 149 ]
    }
    {
        pos = (48760.0, -1207.0, -29700.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_5_6
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 150 ]
    }
    {
        pos = (48800.0, -1207.0, -28850.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_5_7
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 151 ]
    }
    {
        pos = (48900.0, -1207.0, -28250.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_way_5_8
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 4951
        pos = (49080.0, -1115.79, -28240.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_canoe_land_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (53500.0, -1207.0, -29250.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_canoe_5
        class = gameobject
        type = Canoe
        profile = Veh_canoe
        locatable
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 450
    }
    {
        cell_id = 4951
        pos = (49080.0, -1115.79, -28240.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_51
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4951
        pos = (49060.62, -1117.17, -28228.42)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_52
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 4950
        pos = (49104.09, -1098.94, -28269.21)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_boatman_53
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (54050.0, -1210.0, -30500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_1_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 158 ]
    }
    {
        pos = (53300.0, -1210.0, -31500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_1_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 159 ]
    }
    {
        pos = (52300.0, -1210.0, -31900.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_1_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 160 ]
    }
    {
        pos = (51000.0, -1210.0, -31900.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_1_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 161 ]
    }
    {
        pos = (49900.0, -1210.0, -31460.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_1_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (54100.0, -1210.0, -29600.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_keel_1
        class = gameobject
        type = keelboat
        profile = Veh_KeelBoat
        locatable
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 450
    }
    {
        cell_id = 354
        pos = (54100.0, -1140.0, -29900.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_keel_gun_1
        class = gameobject
        type = Cannon02
        profile = Object_Cannon02
        UseObstacleRadius
        fixed_weapon
        obstacleradius = 40.0
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 354
        pos = (49621.0, -1140.0, -31349.0)
        angles = (0.0, -1.1903, 0.0)
        name = m_holloway_keel_node_1
        class = areanode
        type = fixed_weapon
        RenderToViewport
        SelectRenderOnly
        area = m_holloway_keel_area_1
        action = ANA_Firing_LargeCannon
        links = [ 163 ]
    }
    {
        cell_id = 354
        pos = (54100.0, -1140.0, -29840.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_gunner_1
        class = pedestrian
        type = Ped_FortSoldier_Cannon
        profile = Ped_Holloway_Gunner
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (54050.0, -1210.0, -30600.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_2_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 167 ]
    }
    {
        pos = (53400.0, -1210.0, -31800.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_2_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 168 ]
    }
    {
        pos = (51900.0, -1210.0, -32500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_2_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 169 ]
    }
    {
        pos = (50800.0, -1210.0, -32000.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_2_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (54100.0, -1210.0, -29600.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_keel_2
        class = gameobject
        type = keelboat
        profile = Veh_KeelBoat
        locatable
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 450
    }
    {
        cell_id = 354
        pos = (54100.0, -1140.0, -29900.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_keel_gun_2
        class = gameobject
        type = Cannon02
        profile = Object_Cannon02
        UseObstacleRadius
        fixed_weapon
        obstacleradius = 40.0
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 354
        pos = (50527.0, -1140.0, -31876.0)
        angles = (0.0, -1.1442, 0.0)
        name = m_holloway_keel_node_2
        class = areanode
        type = fixed_weapon
        RenderToViewport
        SelectRenderOnly
        area = m_holloway_keel_area_2
        action = ANA_Firing_LargeCannon
        links = [ 171 ]
    }
    {
        cell_id = 354
        pos = (54100.0, -1140.0, -29840.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_gunner_2
        class = pedestrian
        type = Ped_FortSoldier_Cannon
        profile = Ped_Holloway_Gunner
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (54050.0, -1210.0, -30600.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_3_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 175 ]
    }
    {
        pos = (53500.0, -1210.0, -32000.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_3_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 176 ]
    }
    {
        pos = (52600.0, -1210.0, -32500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_3_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 177 ]
    }
    {
        pos = (51800.0, -1210.0, -32300.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_keel_way_3_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        pos = (54100.0, -1210.0, -29600.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_keel_3
        class = gameobject
        type = keelboat
        profile = Veh_KeelBoat
        locatable
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 450
    }
    {
        cell_id = 354
        pos = (54100.0, -1140.0, -29900.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_keel_gun_3
        class = gameobject
        type = Cannon02
        profile = Object_Cannon02
        UseObstacleRadius
        fixed_weapon
        obstacleradius = 40.0
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
    }
    {
        cell_id = 354
        pos = (51509.0, -1140.0, -32227.0)
        angles = (0.0, -1.3258, 0.0)
        name = m_holloway_keel_node_3
        class = areanode
        type = fixed_weapon
        RenderToViewport
        SelectRenderOnly
        area = m_holloway_keel_area_3
        action = ANA_Firing_LargeCannon
        links = [ 179 ]
    }
    {
        cell_id = 354
        pos = (54100.0, -1140.0, -29840.0)
        angles = (0.0, 3.1416, 0.0)
        name = m_holloway_gunner_3
        class = pedestrian
        type = Ped_FortSoldier_Cannon
        profile = Ped_Holloway_Gunner
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10653
        pos = (50150.0, -1046.0, -27385.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_foot_1
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10704
        pos = (50065.0, -1073.0, -27810.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_foot_2
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_MalitiaPistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10654
        pos = (49980.0, -1059.0, -27385.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_foot_3
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10648
        pos = (49980.0, -1067.0, -27470.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_foot_4
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_MalitiaPistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10654
        pos = (49895.0, -1066.0, -27385.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_foot_5
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10653
        pos = (49895.0, -1074.0, -27470.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_foot_6
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_MalitiaPistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10654
        pos = (49810.0, -1081.0, -27385.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_foot_7
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Holloway_Bomber
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10653
        pos = (49810.0, -1087.0, -27470.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_foot_8
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Holloway_Bomber
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10694
        pos = (49810.0, -1072.0, -27215.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_foot_9
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_MalitiaShotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10694
        pos = (49810.0, -1077.0, -27300.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_foot_10
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_MalitiaShotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10654
        pos = (49725.0, -1096.0, -27385.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_foot_11
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_MalitiaShotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10646
        pos = (49725.0, -1101.0, -27470.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_holloway_foot_12
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_MalitiaShotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (47930.0, -708.44, -29200.0)
        angles = (0.0, 1.5708, 0.0)
        name = m_holloway_away_start
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 9303
        pos = (50990.0, -1024.8, -26584.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 196 ]
    }
    {
        cell_id = 10621
        pos = (50418.0, -995.0, -26947.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 197 ]
    }
    {
        cell_id = 10658
        pos = (49927.0, -1090.1, -27189.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 198 ]
    }
    {
        cell_id = 10653
        pos = (49851.0, -1077.3, -27423.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 199 ]
    }
    {
        cell_id = 10629
        pos = (50200.0, -1057.1, -27480.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_5
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 200 ]
    }
    {
        cell_id = 10704
        pos = (50190.0, -1084.9, -27804.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_6
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 201 ]
    }
    {
        cell_id = 10665
        pos = (50474.0, -1078.0, -27850.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_7
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 202 ]
    }
    {
        cell_id = 10670
        pos = (50650.0, -1086.1, -28250.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_8
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 203 ]
    }
    {
        cell_id = 10688
        pos = (50600.0, -1136.2, -28640.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_9
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 204 ]
    }
    {
        cell_id = 10627
        pos = (50500.0, -1171.9, -28973.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_10
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 205 ]
    }
    {
        cell_id = 1694
        pos = (50118.0, -1121.9, -29149.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_11
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 206 ]
    }
    {
        cell_id = 1685
        pos = (49926.0, -1023.9, -29365.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_12
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 207 ]
    }
    {
        cell_id = 1728
        pos = (49565.0, -953.1, -29340.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_13
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 208 ]
    }
    {
        cell_id = 1423
        pos = (49278.0, -903.2, -29250.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_14
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 209 ]
    }
    {
        cell_id = 1424
        pos = (48827.0, -812.6, -29330.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_15
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 210 ]
    }
    {
        cell_id = 1432
        pos = (48400.0, -755.9, -29300.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_16
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 211 ]
    }
    {
        cell_id = 1425
        pos = (47875.0, -680.4, -29353.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_road_far_17
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 84 ]
    }
    {
        cell_id = 2566
        pos = (21060.0, -1062.2, -44870.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_at_shore
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 7782
        pos = (20920.0, -1075.6, -44313.0)
        angles = (0.0, 2.3562, 0.0)
        name = m_holloway_cut_spot_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 2566
        pos = (20863.4, -1076.4, -44426.1)
        angles = (0.0, -2.3562, 0.0)
        name = m_holloway_cut_spot_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 2638
        pos = (21096.8, -1066.6, -44164.5)
        angles = (0.0, 2.3562, 0.0)
        name = m_holloway_cut_spot_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 2566
        pos = (20856.4, -1075.8, -44574.6)
        angles = (0.0, -0.7854, 0.0)
        name = m_holloway_cut_rider_1
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2566
        pos = (20856.4, -1075.8, -44574.6)
        angles = (0.0, -0.7854, 0.0)
        name = m_holloway_cut_horse_1
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 2566
        pos = (20930.6, -1074.4, -44500.4)
        angles = (0.0, -0.7854, 0.0)
        name = m_holloway_cut_rider_2
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2566
        pos = (20930.6, -1074.4, -44500.4)
        angles = (0.0, -0.7854, 0.0)
        name = m_holloway_cut_horse_2
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 7782
        pos = (21004.9, -1073.1, -44426.1)
        angles = (0.0, -0.7854, 0.0)
        name = m_holloway_cut_rider_3
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 7782
        pos = (21004.9, -1073.1, -44426.1)
        angles = (0.0, -0.7854, 0.0)
        name = m_holloway_cut_horse_3
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 7781
        pos = (21079.1, -1068.8, -44351.9)
        angles = (0.0, -0.7854, 0.0)
        name = m_holloway_cut_rider_4
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 7781
        pos = (21079.1, -1068.8, -44351.9)
        angles = (0.0, -0.7854, 0.0)
        name = m_holloway_cut_horse_4
        class = pedestrian
        type = Horse_01
        profile = Ped_Horse
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 0
        lod_dist1 = 260
        lod_dist2 = 500
    }
    {
        cell_id = 2566
        pos = (20739.7, -1082.9, -44585.2)
        angles = (0.0, 0.7854, 0.0)
        name = m_holloway_cut_man_1
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2566
        pos = (20718.5, -1085.5, -44655.9)
        angles = (0.0, 0.7854, 0.0)
        name = m_holloway_cut_man_2
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2566
        pos = (20644.2, -1088.5, -44553.4)
        angles = (0.0, 0.7854, 0.0)
        name = m_holloway_cut_man_3
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2566
        pos = (20651.3, -1090.6, -44680.7)
        angles = (0.0, 0.7854, 0.0)
        name = m_holloway_cut_rower_1
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2566
        pos = (20630.1, -1092.7, -44701.9)
        angles = (0.0, 0.7854, 0.0)
        name = m_holloway_cut_rower_2
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 2566
        pos = (20608.9, -1094.7, -44723.1)
        angles = (0.0, 0.7854, 0.0)
        name = m_holloway_cut_rower_3
        class = pedestrian
        type = Ped_Magruder_Malitia
        profile = Ped_Magruder_Malitia
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (20230.0, -1203.0, -44480.0)
        angles = (0.0, -2.4, 0.0)
        name = m_holloway_cut_canoe_1
        class = gameobject
        type = Canoe
        profile = Veh_canoe
        locatable
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 450
    }
    {
        pos = (20470.0, -1203.0, -44290.0)
        angles = (0.0, -2.3, 0.0)
        name = m_holloway_cut_canoe_2
        class = gameobject
        type = Canoe
        profile = Veh_canoe
        locatable
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 450
    }
    {
        pos = (20630.0, -1203.0, -44130.0)
        angles = (0.0, -2.5, 0.0)
        name = m_holloway_cut_canoe_3
        class = gameobject
        type = Canoe
        profile = Veh_canoe
        locatable
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 450
    }
    {
        pos = (19500.0, -1203.0, -45250.0)
        angles = (0.0, -1.8, 0.0)
        name = m_holloway_cut_keel
        class = gameobject
        type = keelboat
        profile = Veh_KeelBoat
        locatable
        RenderToViewport
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 450
    }
    {
        pos = (20000.0, -1203.0, -44720.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_cut_river_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 235 ]
    }
    {
        pos = (19650.0, -1203.0, -44850.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_cut_river_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 236 ]
    }
    {
        pos = (18800.0, -1203.0, -44950.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_cut_river_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
    {
        cell_id = 2584
        pos = (21450.0, -1042.1, -44330.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_cut_road_1
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 238 ]
    }
    {
        cell_id = 2587
        pos = (21900.0, -1021.2, -44280.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_cut_road_2
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 239 ]
    }
    {
        cell_id = 2625
        pos = (22400.0, -1012.4, -44230.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_cut_road_3
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
        links = [ 240 ]
    }
    {
        cell_id = 2625
        pos = (22900.0, -1000.8, -43950.0)
        angles = (0.0, 0.0, 0.0)
        name = m_holloway_cut_road_4
        class = waypoint
        type = #"Default"
        createdatstart
        RenderToViewport
        SelectRenderOnly
    }
]
