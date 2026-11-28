event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "H1", "H1");
check_global_position = true;
occupation = "darrel";
time_period_night = time_period_day;
name = ds_list_find_value(global.npc_constant_name, 84);
scr_selling_loot_category(choose("food", "beverage", "alcohol", "junk"), irandom_range(0, 1));
scr_buying_loot_category("alcohol", "beverage", "medicine", "food", "jewelry", "valuable");
scr_npc_gold_init(10, 40);
Material_Spec[0] = "metal";
can_repair = true;
trade_tags = "aldor common";
chat = false;
dialog_id = "npc_generic";

if (scr_quest_get_progress("GatheringFollowersMaster", "GatheringFollowersMaster_CloserCamp") == 0 || scr_quest_get_progress("GatheringFollowersMaster", "GatheringFollowersMaster_FreeSpace") == 0)
    dialog_id = "caravan_darrel_prepare";
