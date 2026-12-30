mission = {
    text = "HOLLOWAY'S LAST STAND"
    assets_from = "m_s_re2"
    start_zone = "z_outskirts"
    // Go to the camp, wherever the mission is started from.
    force_restart
    time = night
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_STAND_DONE
    award_text = "THE APACHES KEPT THE GUN FOR YOU"
    award = [ { stat=Cash increment=25 } ]
    load_text = "Captain Holloway has made camp where the railroad forks north of Empire. He has a Gatling gun on a wagon, and most of his riders are out looking for Colton White. The Blackfeet and the Apaches are waiting for the sun. The gun has to go first."
}
