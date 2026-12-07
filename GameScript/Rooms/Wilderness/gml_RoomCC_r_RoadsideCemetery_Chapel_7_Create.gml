if (!scr_quest_get_progress("BlackTablet", "BlackTablet_Free"))
{
    ai_is_on = false;
    is_ignored_by_enemies = true;
    hasCTA = false;
    bEVS = 0;
    bPRR = 0;
}

idle_state = false;
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
scr_npc_lines_black_tablet_update_chapel_exit_target();
myfloor_counter = "H1";
