mission = {
    text = "IN YOUR NAME"
    assets_from = "m_s_re2"
    start_zone = "z_ranch"
    // Go to the ranch, wherever the mission is started from.
    force_restart
    time = evening
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_NAME_DONE
    award_text = "THE RANCHER TOOK THE POSTER DOWN"
    award = [ { stat=Cash increment=25 } ]
    load_text = "The poster says Colton White is a robber, an arsonist and a murderer, last seen riding for Hecht Ranch. Colton hasn't been there in weeks. Somebody is, and he is using his name."
}
