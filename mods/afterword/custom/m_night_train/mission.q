mission = {
    text = "NIGHT TRAIN"
    assets_from = "m_st"
    sounds_from = "m_st"
    open_ends = [ #0xff3f7bbe #0xdae99f45 ]
    start_zone = "z_dodgeskirts"
    // Go to Dodge, wherever the mission is started from.
    force_restart
    time = night
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_TRAIN_DONE
    award_text = "THE LAST MAN HAD SOME CASH ON HIM"
    award = [ { stat=Cash increment=25 } ]
    load_text = "The railroad is finished, and nobody is left to stop it. Tonight the last of Magruder's gold leaves Dodge on the night train to Empire, with every gun he ever hired riding on top of it."
}
