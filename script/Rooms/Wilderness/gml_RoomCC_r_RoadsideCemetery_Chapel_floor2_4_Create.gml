if (scr_quest_get_active("BlackTablet") && !scr_npc_lines_black_tablet_is_ritual_complete())
{
    __dsDebuggerListClear(myfloor_list);
    ds_list_add(myfloor_list, "H1", "H1", "H1", "H1");
    target_array = [392576, 392576, 392576, 392576];
}
else
{
    target_array = [392576, 392576, 392576, 392577];
    time_period_night = do_sleep;
}

myfloor_counter = "H2";
