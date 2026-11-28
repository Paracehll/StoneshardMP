event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "T1", "T1", "T1", "T1");
myfloor_counter = "T1";
myfloor = "T1";
occupation = "darrel";
idle_state = false;
name = ds_list_find_value(global.npc_constant_name, 84);
can_trade_array = [0, 0, 0, 0];
trade_tags = "aldor common";
chat = false;
dialog_id = "npc_generic";

if (scr_quest_get_started("GatheringFollowersMaster"))
    dialog_id = "hiring_master_inn";

time_period_night = do_animation;
