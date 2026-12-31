mission = {
    text = "HOLLOWAY'S LAST STAND"
    assets_from = "m_s_re2"
    start_zone = "z_outskirts"
    // Go to the camp, wherever the mission is started from.
    force_restart
    time = afternoon
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_STAND_DONE
    award_text = "THE APACHES KEPT THE GUN FOR YOU"
    award = [ { stat=Cash increment=25 } ]
    load_text = "Captain Holloway has made camp where the railroad forks north of Empire. He has dug in on the slope, with a Gatling gun on a wagon. The Blackfeet and the Apaches have come with every horse they have, and they are waiting for Colton White."
}
