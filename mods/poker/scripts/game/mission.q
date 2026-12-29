// Saved: Colton cleaned out the table in Empire. The afterword mod clears it. It keeps a
// list of the numbers it uses, from 200 up.
POKER_EMPIRE_WON = 219

// The tables. Everyone starts with 100 chips, which is fixed in the exe, so it's
// the price of a chip that differs. The buy-in is 100 chips. round picks the
// game's own opponents and rules: with 1 to 3 Colton can cheat, but only on Easy
// and Normal.
poker_tables_dodge = [
    { buy_in=10 chips_per_dollar=10 round=1 stage=Side_THE_Stage1 text="$10 TABLE" }
]
poker_tables_empire = [
    { buy_in=25 chips_per_dollar=4 round=5 stage=Side_THE_Stage4 text="$25 TABLE" }
]
// Instead of the last list once the game is 100% complete.
poker_tables_empire_100 = [
    { buy_in=25 chips_per_dollar=4 round=5 stage=Side_THE_Stage4 text="$25 TABLE" }
    { buy_in=100 chips_per_dollar=1 round=6 stage=Side_THE_Stage4 text="$100 TABLE" }
]
// The table Colton sits at.
poker_table = { buy_in=10 chips_per_dollar=10 round=1 stage=Side_THE_Stage1 text="$10 TABLE" }

// Spawned with noqbid by the dealers: it outlives the pak they're in. The game's
// ConditionallyEnterSideMission without its check for tournaments left to win.
script poker_sit_down
    set_cash amount=(store_cash - (poker_table.buy_in))
    hero:inventory_save_mission
    hero:inventory_save_checkpoint
    Mission_Load_Fadeout
    SideMission side_mission=m_s_the restart_stage=(poker_table.stage) asyncload=0
endscript

// What counts towards 100%: the game's list without poker (m_s_the), which can't
// be completed any more.
completion_side_missions = [
    m_s_ktp
    m_s_ktp2
    m_s_re
    m_s_re2
    m_s_hc
    m_s_hunting_grizzly
    m_s_pex_starter
    m_s_pex2
    m_s_pex_stumpy
    m_s_pex1
    m_s_pex_cletus
    m_s_pex_attorney
    m_s_pex_jesse
    m_s_pex_speedy
    m_s_pex_shopkeep
    m_s_pex_mayor
    m_s_bounty1
    m_s_bounty2
    m_s_bounty3
    m_s_bounty4
    m_s_bounty5
    m_s_bounty6
    m_s_bounty7
    m_s_bounty8
    m_s_bounty9
    m_s_bounty10
    m_s_bounty11
    m_s_bounty12
]
