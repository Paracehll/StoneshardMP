event_inherited();
town = "Mannshire";
occupation = "peasant";
scr_buying_loot_category("alcohol", "beverage", "jewelry", "food");
scr_npc_gold_init(20, 50);
sex = "female";
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "H1", "H2");
scr_mannshire_questNewOrchardHive_init_npc();
