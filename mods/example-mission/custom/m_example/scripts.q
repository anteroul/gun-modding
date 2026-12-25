m_example_checkpoints = {
    outlaw = {
        checkpoint
        text = str_m_example_outlaw
        restartnode = m_example_start
        zone = "z_dodge"
        run = example_outlaw
    }
}
example_outlaws = [ m_example_outlaw ]

script example_outlaw
    cm_objective text=str_m_example_goal
    cm_wave peds=example_outlaws
    cm_complete
endscript
