mission = {
    text = "FASTEST GUN"
    assets_from = "m_s_bounty12"
    start_zone = "z_dodge"
    // Go to Dodge, wherever the mission is started from.
    force_restart
    time = afternoon
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_DUEL_DONE
    award_text = "NOBODY IN DODGE IS FASTER"
    award = [ { stat=Cash increment=30 } ]
    load_text = "Kill enough men, and your name starts to travel. Sooner or later somebody comes to town to find out if it's true."
}
