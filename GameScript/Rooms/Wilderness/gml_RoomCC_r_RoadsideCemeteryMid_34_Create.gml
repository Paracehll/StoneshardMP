if (scr_npc_lines_black_tablet_is_ritual_stage())
{
    __dsDebuggerListClear(myfloor_list);
    ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
    scr_npc_set_target(1014);
    idle_state = false;
}
else if (scr_quest_get_progress("BlackTablet", "BlackTablet_PriestSurvival") == -2 || scr_npc_lines_black_tablet_is_ritual_failed())
{
    __dsDebuggerListClear(myfloor_list);
    ds_list_add(myfloor_list, "H1", "H1", "H1", "H1");
    target_array = [218706, 218706, 218706, 218706];
}
else if (scr_quest_get_progress("BlackTablet", "BlackTablet_Free"))
{
    target_array = [218708, 218707, 218706, 218706];
}

time_period_morning = do_animation;
time_period_day = do_animation;
time_period_evening = do_animation;
time_period_night = do_animation;
myfloor_counter = "S1";
