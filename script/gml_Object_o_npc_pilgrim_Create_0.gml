event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
target = -4;
scr_buying_loot_category("medicine", "beverage", "food", "book");
occupation = "pilgrim";
scr_npc_gold_init(10, 100);
Restock_Time = 999;
dialog_id = "npc_pilgrim";
