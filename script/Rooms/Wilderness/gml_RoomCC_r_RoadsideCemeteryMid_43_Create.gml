if (scr_npc_lines_black_tablet_is_ritual_stage())
{
    __dsDebuggerListClear(myfloor_list);
    ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
    scr_npc_set_target(8416);
}
else
{
    __dsDebuggerListClear(myfloor_list);
    ds_list_add(myfloor_list, "H1", "H1", "H1", "H1");
    target_array = [218705, 218705, 218705, 218705];
}

myfloor_counter = "S1";
time_period_morning = do_animation;
time_period_day = do_animation;
time_period_evening = do_animation;
time_period_night = do_animation;
no_tp = true;
