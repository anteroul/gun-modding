// Showdown in Dodge: three waves down Main Street. Dying restarts the
// current wave.
m_showdown_checkpoints = {
    street = {
        checkpoint
        text = str_m_showdown_street
        restartnode = m_showdown_start
        zone = "z_dodge"
        run = showdown_street
    }
    flank = {
        checkpoint
        text = str_m_showdown_flank
        restartnode = m_showdown_start
        zone = "z_dodge"
        run = showdown_flank
    }
    leader = {
        checkpoint
        text = str_m_showdown_leader
        restartnode = m_showdown_start
        zone = "z_dodge"
        run = showdown_leader
    }
}
showdown_wave1 = [ m_showdown_w1_01 m_showdown_w1_02 m_showdown_w1_03 m_showdown_w1_04 ]
showdown_wave2 = [ m_showdown_w2_01 m_showdown_w2_02 m_showdown_w2_03 m_showdown_w2_04 m_showdown_w2_05 ]
showdown_wave3 = [ m_showdown_w3_boss m_showdown_w3_01 m_showdown_w3_02 ]

script showdown_street
    cm_ally name=m_showdown_bat
    cm_objective text=str_m_showdown_street_goal
    cm_wave peds=showdown_wave1
endscript


script showdown_flank
    cm_ally name=m_showdown_bat
    cm_objective text=str_m_showdown_flank_goal
    cm_wave peds=showdown_wave2
endscript


script showdown_leader
    cm_ally name=m_showdown_bat
    cm_objective text=str_m_showdown_leader_goal
    cm_wave peds=showdown_wave3 leader=m_showdown_w3_boss
    cm_complete
endscript
