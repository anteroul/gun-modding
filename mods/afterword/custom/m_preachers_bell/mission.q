mission = {
    text = "THE PREACHER'S BELL"
    assets_from = "m_s_bounty11"
    start_zone = "z_foothills"
    // Go to the meeting house, wherever the mission is started from.
    force_restart
    time = evening
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_BELL_DONE
    award_text = "THE PREACHER THANKS YOU"
    award = [ { stat=Cash increment=15 } ]
    load_text = "The settlement by the river is gone, all but the meeting house. Every evening the bell still rings there, for one man who hasn't come home. Others hear it too."
}
