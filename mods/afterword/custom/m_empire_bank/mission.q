mission = {
    text = "THE EMPIRE BANK"
    assets_from = "m_js"
    start_zone = "z_lveast"
    // Outside the town, wherever the mission is started from.
    force_restart
    time = afternoon
    type = side
    next = m_s_master
    stranger
    unlisted
    on_complete = afterword_complete
    done = AFTERWORD_BANK_DONE
    award_text = "YOUR SHARE OF MAGRUDER'S MONEY"
    award = [ { stat=Cash increment=75 } ]
    load_text = "Magruder is dead, but his money still sits in the safe of the Empire bank, down in the cellar. Soapy talks to the teller, Chavez waits behind the building with the horses. The safe is yours."
}
