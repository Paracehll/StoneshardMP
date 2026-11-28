if (scr_quest_get_active("BlackTablet") && !scr_npc_lines_black_tablet_is_ritual_complete())
{
    __dsDebuggerListClear(myfloor_list);
    ds_list_add(myfloor_list, "H1", "H1", "H1", "H1");
    target_array = [388666, 388666, 388666, 388666];
}
else
{
    __dsDebuggerListClear(myfloor_list);
    ds_list_add(myfloor_list, "H1", "H1", "H1", "H2");
    target_array = [388666, 388666, 388666, 388667];
}

myfloor_counter = "H1";
