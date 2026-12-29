mission = {
    text = "NED'S BOTTLE"
    assets_from = "m_s_bounty3"
    start_zone = "z_steamboat"
    // Go to the wreck, wherever the mission is started from.
    force_restart
    time = evening
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_NED_DONE
    award_text = "BILL PAYS WHAT HE OWED NED"
    award = [ { stat=Cash increment=10 } ]
    load_text = "The Morning Star still lies where the river left her. One Eye Bill has a debt to pay there: one bottle, to a man who can't drink it any more."
}
