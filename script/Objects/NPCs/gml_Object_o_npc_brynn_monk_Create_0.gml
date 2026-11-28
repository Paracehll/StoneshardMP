event_inherited();
occupation = "monk";
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "T1", "T1", "T2", "T2");
myfloor = "T1";
scr_buying_loot_category("beverage", "jewelry", "valuable", "food");
scr_npc_gold_init(5, 50);
chat = true;
