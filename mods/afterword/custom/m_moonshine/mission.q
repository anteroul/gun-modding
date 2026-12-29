mission = {
    text = "MOONSHINE"
    assets_from = "m_s_re2"
    start_zone = "z_lveast"
    // Go to the jail, wherever the mission is started from.
    force_restart
    time = afternoon
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_SHINE_DONE
    award_text = "THE MARSHAL PAYS WHAT HE PROMISED"
    award = [ { stat=Cash increment=75 } ]
    load_text = "Hoodoo Brown kept the firewater in Empire to himself. Now that he is dead, everybody with a kettle brews his own, and people go blind from it. The marshal wants the man behind the biggest stills."
}
