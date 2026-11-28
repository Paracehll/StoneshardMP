var _progress = scr_quest_get_progress("BlackTablet", "BlackTablet_Kill");

if (_progress == -1)
{
    with (o_banditQuestBlackTablet)
        ai_is_on = false;
    
    with (o_npc_undertaker_RC)
    {
        scr_npc_set_global_info("current_floor", "H1");
        myfloor_counter = "H1";
    }
    
    with (o_npc_priest_RC)
        scr_npc_change_animation(5806);
    
    with (o_bandit_chapel01)
        scr_enemy_start_animation(13404);
    
    with (o_bandit_chapel02)
        scr_enemy_start_animation(4986);
    
    with (o_bandit_chapel03)
        scr_enemy_start_animation(16911);
    
    with (o_bandit_chapel04)
        scr_enemy_start_animation(8821);
}
else if (_progress == 0 && (scr_dialogue_complete("__blacktablet_priestdead_flag") || scr_dialogue_complete("__blacktablet_captivedead_flag")))
{
    scr_npc_lines_black_tablet_kill_npcs(true);
    scr_quest_set_progress("BlackTablet", "BlackTablet_PriestSurvival", -2);
}
