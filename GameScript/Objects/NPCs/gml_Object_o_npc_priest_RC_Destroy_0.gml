event_inherited();

if (is_full_destroy && room != r_test)
{
    scr_npc_lines_black_tablet_npc_check_kill();
    
    if (scr_quest_get_progress("BlackTablet", "BlackTablet_FirstWave") >= 0 && !scr_dialogue_complete("blackTabletRitualFailPriest00"))
    {
        scr_dialogue_complete("blackTabletRitualFailPriest00", true);
        scr_npc_lines_black_tablet_ritual_failure(false, true);
    }
}
