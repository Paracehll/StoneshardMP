if (!(scr_quest_get_progress("BlackTablet", "BlackTablet_FirstWave") >= 0 && scr_quest_get_progress("BlackTablet", "BlackTablet_ThirdWave") <= 0) || scr_npc_lines_black_tablet_is_ritual_failed() || scr_npc_lines_black_tablet_is_ritual_complete() || !scr_quest_get_active("BlackTablet"))
{
    var _num = scr_globaltile_get("quest_turn_counter");
    
    if (_num >= 0)
        scr_globaltile_delete("quest_turn_counter");
    
    instance_destroy();
    exit;
}
