mission = {
    text = "BOTTLE SHOOTER"
    assets_from = "m_test"
    start_zone = "z_ranch"
    // Go to the ranch, wherever the mission is started from.
    force_restart
    time = afternoon
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_bottles_complete
    done = AFTERWORD_BOTTLES_DONE
    award_text = "THE OLD MAN PAYS UP"
    award = [ { stat=Cash increment=5 } ]
    load_text = "An old man, ten empty bottles and a water trough. He has been shooting at them all day, and there are still ten."
}
