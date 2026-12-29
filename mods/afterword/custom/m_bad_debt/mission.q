mission = {
    text = "BAD DEBT"
    assets_from = "m_s_re2"
    start_zone = "z_lvwest"
    // Go to Empire, wherever the mission is started from.
    force_restart
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_DEBT_DONE
    award_text = "THE GAMBLER SHARES WHAT WAS LEFT"
    award = [ { stat=Cash increment=20 } ]
    load_text = "The money you won in Empire was owed to a man called Pruitt, who lends to gamblers. He waits behind the hotel, and he isn't known for his patience."
}
