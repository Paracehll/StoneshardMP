event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "T1", "H1");
occupation = "apprentice";
scr_selling_loot_category(choose("food", "beverage", "alcohol", "junk"), irandom_range(0, 1));
scr_buying_loot_category("alcohol", "beverage", "medicine", "food", "jewelry", "valuable");
scr_npc_gold_init(20, 50);
trade_tags = "aldor common";
chat = true;
