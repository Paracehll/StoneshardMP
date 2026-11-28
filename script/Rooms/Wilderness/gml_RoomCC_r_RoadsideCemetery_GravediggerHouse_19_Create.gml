if (scr_npc_lines_black_tablet_is_ritual_stage())
{
    __dsDebuggerListClear(myfloor_list);
    ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
    target_array = [392521, 392521, 392521, 392521];
}
else if (scr_quest_get_progress("BlackTablet", "BlackTablet_PriestSurvival") == -2 || scr_npc_lines_black_tablet_is_ritual_failed())
{
    target_array = [392524, 392524, 392524, 392524];
    time_period_morning = do_animation;
    time_period_day = do_animation;
    time_period_evening = do_animation;
    time_period_night = do_animation;
}
else if (scr_quest_get_progress("BlackTablet", "BlackTablet_Free"))
{
    target_array = [392521, 392521, 392522, 392523];
}

myfloor_counter = "T1";
