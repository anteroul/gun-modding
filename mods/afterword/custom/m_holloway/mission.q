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
    load_text = "Magruder is dead, but not every man who followed him is. They answer to Captain Silas Holloway now, a foul-mouthed bastard who wants the fort back and everyone in it dead. Somebody called Colton White took Magruder's gold, and Holloway wants his head for it."
}
