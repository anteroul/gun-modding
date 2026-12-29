mission = {
    text = "HOLLOWAY'S CRUSADE"
    assets_from = "m_af"
    sounds_from = "m_af"
    start_zone = "z_fort"
    // Go to the fort, wherever the mission is started from.
    force_restart
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_FORT_DONE
    award_text = "THE BLACKFEET SHARE WHAT THE SOLDIERS LEFT"
    award = [ { stat=Cash increment=25 } ]
    load_text = "Magruder is dead, but not every man who followed him is. They answer to Captain Silas Holloway now, who holds that God gave this land to his kind alone. Someone called Colton White took Magruder's gold. He means to take it out on Colton, and on every Indian in the fort."
}
