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
    load_text = "Magruder is dead, but not every man who followed him is. They answer to Captain Silas Holloway now. He has a short temper and hates Indians more than anything but losing money. He says the major's gold was his, and that Colton White stole it off the train. He wants it back, and the fort, and Colton's hide."
}
