event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "H1");
scr_selling_loot_object(choose(5076, 5047, 5213, 5086, 5210, 4993, 3722, 2023, 5261, 5257, 5259), irandom_range(0, 1));
scr_npc_gold_init(5);
occupation = "monk";
chat = false;
