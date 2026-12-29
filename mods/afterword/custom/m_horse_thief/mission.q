mission = {
    text = "HORSE THIEF"
    assets_from = "m_s_bounty4"
    start_zone = "z_seplains"
    // Go to the plains, wherever the mission is started from.
    force_restart
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_HORSE_DONE
    award_text = "THE RANCHER PAYS UP"
    award = [ { stat=Cash increment=10 } ]
    load_text = "A rancher got down to water his mare, and a man he had never seen rode off on her. They're headed west, for the Badlands. She's all he has, so mind where you shoot."
}
