mission = {
    text = "OUTHOUSE TROUBLE"
    assets_from = "m_s_re2"
    start_zone = "z_mine"
    // Go to the mine, wherever the mission is started from.
    force_restart
    time = afternoon
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_OUTHOUSE_DONE
    award_text = "HE PAYS YOU WITH HIS CUSTOMERS' MONEY"
    award = [ { stat=Cash increment=20 } ]
    load_text = "Nobody digs at Magruder's mine any more. That didn't stop Jasper Finch from selling maps to the gold in it. Now his customers are back, and he has locked himself in the only door they left standing."
}
