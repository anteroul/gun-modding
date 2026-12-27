// The way is the game's own, from the mission where Clay and Colton rob a train
// (m_st), and so are the places the first cars start from. Everyone else is put on
// the train by scripts.q: where they are here only has to be on the ground.
nodes = [
    {
        cell_id = 10939
        pos = (48571.0, -1250.0, -9500.0)
        angles = (0.0, -1.54, 0.0)
        name = m_night_train_start
        class = restart
        type = player1
        createdatstart
        restartname = "P1: Restart"
        restart_types = [ player1 multiplayer horse ]
    }
    {
        pos = (47062.254, -1255.4403, -9654.923)
        angles = (0.0, -1.544618, 0.0)
        name = m_night_train_engine
        class = train
        type = Boxcar
        AbsentInNetGames
        suspenddistance = 1000000
        lod_dist1 = 400
        lod_dist2 = 450
        profile = TrainCar_Engine
    }
    {
        pos = (47814.44, -1255.4403, -9685.377)
        angles = (0.0, -1.544618, 0.0)
        name = m_night_train_tender
        class = train
        type = Boxcar
        AbsentInNetGames
        suspenddistance = 1000000
        lod_dist1 = 400
        lod_dist2 = 450
        profile = TrainCar_Tender
    }
    {
        pos = (48571.32, -1255.4403, -9712.622)
        angles = (0.0, -1.544618, 0.0)
        name = m_night_train_flat_1
        class = train
        type = Boxcar
        AbsentInNetGames
        suspenddistance = 1000000
        lod_dist1 = 400
        lod_dist2 = 450
        profile = TrainCar_Night_Flatbed_A
    }
    {
        pos = (49312.04, -1255.4403, -9700.821)
        angles = (0.0, -1.544618, 0.0)
        name = m_night_train_flat_2
        class = train
        type = Boxcar
        AbsentInNetGames
        suspenddistance = 1000000
        lod_dist1 = 400
        lod_dist2 = 450
        profile = TrainCar_Night_Flatbed_B
    }
    {
        pos = (50031.086, -1255.4403, -9694.383)
        angles = (0.0, -1.544618, 0.0)
        name = m_night_train_flat_3
        class = train
        type = Boxcar
        AbsentInNetGames
        suspenddistance = 1000000
        lod_dist1 = 400
        lod_dist2 = 450
        profile = TrainCar_Night_Flatbed_A
    }
    {
        pos = (50763.49, -1255.4403, -9677.176)
        angles = (0.0, -1.544618, 0.0)
        name = m_night_train_flat_4
        class = train
        type = Boxcar
        AbsentInNetGames
        suspenddistance = 1000000
        lod_dist1 = 400
        lod_dist2 = 450
        profile = TrainCar_Night_Flatbed_B
    }
    {
        pos = (51490.0, -1255.4403, -9660.0)
        angles = (0.0, -1.544618, 0.0)
        name = m_night_train_box
        class = train
        type = Boxcar
        AbsentInNetGames
        suspenddistance = 1000000
        lod_dist1 = 400
        lod_dist2 = 450
        profile = TrainCar_Boxcar_B
    }
    {
        cell_id = 10939
        pos = (48340.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_last_man
        class = pedestrian
        type = Ped_Stockman
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Stockman
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48310.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_seth
        class = pedestrian
        type = Ped_Seth
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Seth
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48400.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_41
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48430.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_42
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48460.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_43
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48490.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_44
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48520.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_45
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48550.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_31
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48580.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_32
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48610.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_33
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48640.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_34
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48670.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_35
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48700.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_21
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48730.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_22
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48760.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_23
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48790.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_24
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48820.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_25
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48850.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_11
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48880.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_12
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48910.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_13
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48940.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_14
        class = pedestrian
        type = Ped_Empire_Pistol
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Pistol
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (48970.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_15
        class = pedestrian
        type = Ped_Empire_Shotgun
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Shotgun
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (49000.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_01
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        cell_id = 10939
        pos = (49030.0, -1250.0, -9500.0)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_02
        class = pedestrian
        type = Ped_Empire_Rifle
        AbsentInNetGames
        RenderToViewport
        SelectRenderOnly
        skeletonname = gun
        profile = Ped_Empire_Rifle
        suspenddistance = 100000
        lod_dist1 = 250
        lod_dist2 = 350
    }
    {
        pos = (43161.625, -1255.4403, -9437.072)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_01
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 33 ]
    }
    {
        pos = (42301.98, -1255.4403, -9052.783)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_02
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 34 ]
    }
    {
        pos = (41464.01, -1255.4403, -8678.245)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_03
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 35 ]
    }
    {
        pos = (41228.44, -1255.4403, -8650.089)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_04
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 36 ]
    }
    {
        pos = (40342.285, -1255.4403, -8649.995)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_05
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 37 ]
    }
    {
        pos = (36869.574, -1255.4403, -8651.303)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_06
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 38 ]
    }
    {
        pos = (36689.395, -1255.4403, -8688.699)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_07
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 39 ]
    }
    {
        pos = (36460.38, -1255.4403, -8784.402)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_08
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 40 ]
    }
    {
        pos = (36258.293, -1255.4403, -8930.573)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_09
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 41 ]
    }
    {
        pos = (36087.832, -1255.4403, -9133.656)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_10
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 42 ]
    }
    {
        pos = (35962.324, -1255.4403, -9396.795)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_11
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 43 ]
    }
    {
        pos = (35906.957, -1255.4403, -9768.883)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_12
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 44 ]
    }
    {
        pos = (35930.652, -1255.4403, -9926.956)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_13
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 45 ]
    }
    {
        pos = (36066.492, -1272.5793, -10366.775)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_14
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 46 ]
    }
    {
        pos = (36119.26, -1279.0028, -10605.172)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_15
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 47 ]
    }
    {
        pos = (36156.414, -1278.995, -10895.819)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_16
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 48 ]
    }
    {
        pos = (36152.957, -1296.9187, -11257.412)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_17
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 49 ]
    }
    {
        pos = (36093.867, -1288.4325, -11528.837)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_18
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 50 ]
    }
    {
        pos = (35794.703, -1294.1221, -12183.262)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_19
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 51 ]
    }
    {
        pos = (35731.2, -1299.0503, -12429.593)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_20
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 52 ]
    }
    {
        pos = (35193.984, -1250.6561, -15475.472)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_21
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 53 ]
    }
    {
        pos = (34836.137, -1204.2532, -17399.008)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_22
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 54 ]
    }
    {
        pos = (34771.598, -1209.3252, -17633.432)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_23
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 55 ]
    }
    {
        pos = (34575.813, -1182.3098, -18108.463)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_24
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 56 ]
    }
    {
        pos = (34260.992, -1171.2397, -18887.059)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_25
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 57 ]
    }
    {
        pos = (34012.363, -1122.1565, -19399.646)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_26
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 58 ]
    }
    {
        pos = (33712.074, -1055.3422, -20069.627)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_27
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 59 ]
    }
    {
        pos = (33620.367, -1030.5067, -20423.008)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_28
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 60 ]
    }
    {
        pos = (33543.38, -1019.328, -20684.898)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_29
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 61 ]
    }
    {
        pos = (33427.65, -987.15985, -20919.13)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_30
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 62 ]
    }
    {
        pos = (33264.2, -949.7494, -21148.94)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_31
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 63 ]
    }
    {
        pos = (33064.33, -926.7867, -21359.816)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_32
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 64 ]
    }
    {
        pos = (32829.15, -884.2393, -21539.2)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_33
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 65 ]
    }
    {
        pos = (32554.293, -849.01636, -21674.625)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_34
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 66 ]
    }
    {
        pos = (32294.809, -837.04767, -21760.836)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_35
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 67 ]
    }
    {
        pos = (32077.375, -813.1954, -21798.225)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_36
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 68 ]
    }
    {
        pos = (31813.674, -783.43365, -21806.693)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_37
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 69 ]
    }
    {
        pos = (31520.621, -740.70544, -21775.723)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_38
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 70 ]
    }
    {
        pos = (31252.22, -708.8198, -21698.21)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_39
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 71 ]
    }
    {
        pos = (31046.525, -694.3966, -21613.057)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_40
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 72 ]
    }
    {
        pos = (30833.582, -676.06635, -21479.873)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_41
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 73 ]
    }
    {
        pos = (30613.63, -654.79626, -21297.11)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_42
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 74 ]
    }
    {
        pos = (30454.848, -643.98444, -21179.033)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_43
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 75 ]
    }
    {
        pos = (30240.174, -638.1106, -21048.65)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_44
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 76 ]
    }
    {
        pos = (29971.182, -604.2584, -20916.414)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_45
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 77 ]
    }
    {
        pos = (29696.924, -574.1813, -20828.273)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_46
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 78 ]
    }
    {
        pos = (29427.746, -543.5864, -20789.373)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_47
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 79 ]
    }
    {
        pos = (26413.494, -277.78125, -20785.527)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_48
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 80 ]
    }
    {
        pos = (19654.809, -283.5506, -20777.098)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_49
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 81 ]
    }
    {
        pos = (19423.078, -287.66956, -20758.979)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_50
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 82 ]
    }
    {
        pos = (19180.521, -287.56244, -20698.137)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_51
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 83 ]
    }
    {
        pos = (18977.672, -285.75095, -20618.104)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_52
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 84 ]
    }
    {
        pos = (18781.676, -288.41943, -20520.639)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_53
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 85 ]
    }
    {
        pos = (18575.963, -288.96793, -20383.557)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_54
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 86 ]
    }
    {
        pos = (18401.707, -288.73215, -20214.648)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_55
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 87 ]
    }
    {
        pos = (16851.277, -228.15686, -18428.627)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_56
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 88 ]
    }
    {
        pos = (16098.626, -249.04782, -17554.953)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_57
        class = waypoint
        type = #"Default"
        createdatstart
        links = [ 89 ]
    }
    {
        pos = (15441.1, -276.5687, -16834.592)
        angles = (0.0, 0.0, 0.0)
        name = m_night_train_way_58
        class = waypoint
        type = #"Default"
        createdatstart
    }
]
