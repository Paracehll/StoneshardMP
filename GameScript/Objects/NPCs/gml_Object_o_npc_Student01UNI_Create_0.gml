event_inherited();
occupation = "student";
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "H1", "T1", "H1", "H1");
myfloor = "H1";
scr_selling_loot_object(choose(5208, 5200, 5209, 5210, 3722, 2023, 5004, 4993, 4962, 4966, 5198, 5084, 5261, 5252, 5257), irandom_range(0, 1));
scr_buying_loot_category("alcohol", "beverage", "jewelry", "valuable", "food");
scr_npc_gold_init(5, 50);
chat = true;
