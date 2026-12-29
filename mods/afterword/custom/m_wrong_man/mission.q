mission = {
    text = "THE WRONG MAN"
    assets_from = "m_ss"
    start_zone = "z_dodge"
    // Start on the tower, wherever the mission is started from.
    force_restart
    time = afternoon
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_ROPE_DONE
    award_text = "THE BARBER EMPTIES HIS POCKETS"
    award = [ { stat=Cash increment=15 } ]
    load_text = "Somebody robbed the mail and said his name was Colton White. What's left of the Red Hand has wanted that man for a long time. They have found a barber instead."
}
