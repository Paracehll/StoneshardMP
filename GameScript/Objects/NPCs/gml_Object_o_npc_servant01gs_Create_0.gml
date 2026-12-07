event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "T1", "T1", "T3", "T3");
occupation = "servant";
scr_selling_loot_category(choose("dish", "beverage", "alcohol"), irandom_range(2, 4));
scr_buying_loot_category("alcohol", "beverage", "medicine", "food", "jewelry", "valuable");
Selling_Prices += 0.25;
trade_tags = "aldor elven common uncommon rare cooked";
chat = false;
