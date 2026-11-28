event_inherited();
name = ds_list_find_value(global.npc_constant_name, 41);
time_period_morning = do_animation;
time_period_day = do_animation;
time_period_evening = do_animation;
time_period_night = do_sleep;
id_name = "osbrook_mill_peasant_man";
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "H2");
