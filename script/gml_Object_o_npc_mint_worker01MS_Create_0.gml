event_inherited();
occupation = "worker";
scr_selling_loot_category(choose("food", "beverage", "alcohol", "junk"), irandom_range(0, 1));
scr_buying_loot_category("alcohol", "beverage", "medicine", "food", "jewelry", "valuable");
trade_tags = "aldor common";
chat = true;
voice_tag = "npc_furnace_worker";
