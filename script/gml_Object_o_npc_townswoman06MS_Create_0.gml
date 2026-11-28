event_inherited();
sex = "female";
occupation = "townswoman";
scr_selling_loot_category(choose("food", "beverage", "alcohol", "junk"), irandom_range(0, 1));
scr_buying_loot_category("alcohol", "beverage", "medicine", "food", "jewelry", "valuable");
trade_tags = "aldor common";
chat = true;
