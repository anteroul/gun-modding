// The old man, his bottles on the rims of the water trough at Hecht Ranch, and a
// point at each bottle for him to aim at.
nodes = [
    {
        cell_id = 3134
        pos = (28000.0, -358.2, -690.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_bottles_start
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        cell_id = 3133
        pos = (28000.0, -355.5, -860.0)
        angles = (0.0, -1.5708, 0.0)
        name = m_bottles_man
        class = pedestrian
        type = Ped_Prospector01
        AbsentInNetGames
        skeletonname = gun
        profile = Ped_BottleMan
        Extra_Anims = animload_afterword_drunk
        suspenddistance = 10000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (27633.4, -297.6, -786)
        angles = (0.0, 0.0, 0.0)
        name = m_bottles_bottle_01
        class = gameobject
        bouncy
        type = Bottle01
        AbsentInNetGames
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
        profile = Object_Afterword_Bottle
    }
    {
        pos = (27633.4, -297.6, -762)
        angles = (0.0, 1.3, 0.0)
        name = m_bottles_bottle_02
        class = gameobject
        bouncy
        type = Bottle01
        AbsentInNetGames
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
        profile = Object_Afterword_Bottle
    }
    {
        pos = (27633.4, -297.6, -738)
        angles = (0.0, 2.6, 0.0)
        name = m_bottles_bottle_03
        class = gameobject
        bouncy
        type = Bottle01
        AbsentInNetGames
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
        profile = Object_Afterword_Bottle
    }
    {
        pos = (27633.4, -297.6, -714)
        angles = (0.0, 3.9, 0.0)
        name = m_bottles_bottle_04
        class = gameobject
        bouncy
        type = Bottle01
        AbsentInNetGames
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
        profile = Object_Afterword_Bottle
    }
    {
        pos = (27633.4, -297.6, -690)
        angles = (0.0, 5.2, 0.0)
        name = m_bottles_bottle_05
        class = gameobject
        bouncy
        type = Bottle01
        AbsentInNetGames
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
        profile = Object_Afterword_Bottle
    }
    {
        pos = (27543, -297.6, -774)
        angles = (0.0, 0.3, 0.0)
        name = m_bottles_bottle_06
        class = gameobject
        bouncy
        type = Bottle01
        AbsentInNetGames
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
        profile = Object_Afterword_Bottle
    }
    {
        pos = (27543, -297.6, -750)
        angles = (0.0, 1.6, 0.0)
        name = m_bottles_bottle_07
        class = gameobject
        bouncy
        type = Bottle01
        AbsentInNetGames
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
        profile = Object_Afterword_Bottle
    }
    {
        pos = (27543, -297.6, -726)
        angles = (0.0, 2.9, 0.0)
        name = m_bottles_bottle_08
        class = gameobject
        bouncy
        type = Bottle01
        AbsentInNetGames
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
        profile = Object_Afterword_Bottle
    }
    {
        pos = (27543, -297.6, -702)
        angles = (0.0, 4.2, 0.0)
        name = m_bottles_bottle_09
        class = gameobject
        bouncy
        type = Bottle01
        AbsentInNetGames
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
        profile = Object_Afterword_Bottle
    }
    {
        pos = (27543, -297.6, -678)
        angles = (0.0, 5.5, 0.0)
        name = m_bottles_bottle_10
        class = gameobject
        bouncy
        type = Bottle01
        AbsentInNetGames
        suspenddistance = 0
        lod_dist1 = 400
        lod_dist2 = 401
        profile = Object_Afterword_Bottle
    }
    {
        cell_id = 7608
        pos = (27641.0, -310.0, -787.5)
        angles = (0.0, 0.0, 0.0)
        name = m_bottles_aim_01
        class = waypoint
        type = #"Default"
        createdatstart
    }
    {
        cell_id = 7608
        pos = (27641.0, -310.0, -764.0)
        angles = (0.0, 0.0, 0.0)
        name = m_bottles_aim_02
        class = waypoint
        type = #"Default"
        createdatstart
    }
    {
        cell_id = 7608
        pos = (27641.0, -310.0, -740.5)
        angles = (0.0, 0.0, 0.0)
        name = m_bottles_aim_03
        class = waypoint
        type = #"Default"
        createdatstart
    }
    {
        cell_id = 7608
        pos = (27641.0, -310.0, -717.0)
        angles = (0.0, 0.0, 0.0)
        name = m_bottles_aim_04
        class = waypoint
        type = #"Default"
        createdatstart
    }
    {
        cell_id = 7608
        pos = (27641.0, -310.0, -693.5)
        angles = (0.0, 0.0, 0.0)
        name = m_bottles_aim_05
        class = waypoint
        type = #"Default"
        createdatstart
    }
    {
        cell_id = 7608
        pos = (27641.0, -310.0, -792.4)
        angles = (0.0, 0.0, 0.0)
        name = m_bottles_aim_06
        class = waypoint
        type = #"Default"
        createdatstart
    }
    {
        cell_id = 7608
        pos = (27641.0, -310.0, -773.6)
        angles = (0.0, 0.0, 0.0)
        name = m_bottles_aim_07
        class = waypoint
        type = #"Default"
        createdatstart
    }
    {
        cell_id = 7608
        pos = (27641.0, -310.0, -754.7)
        angles = (0.0, 0.0, 0.0)
        name = m_bottles_aim_08
        class = waypoint
        type = #"Default"
        createdatstart
    }
    {
        cell_id = 7608
        pos = (27641.0, -310.0, -735.9)
        angles = (0.0, 0.0, 0.0)
        name = m_bottles_aim_09
        class = waypoint
        type = #"Default"
        createdatstart
    }
    {
        cell_id = 7608
        pos = (27641.0, -310.0, -717.0)
        angles = (0.0, 0.0, 0.0)
        name = m_bottles_aim_10
        class = waypoint
        type = #"Default"
        createdatstart
    }
]
