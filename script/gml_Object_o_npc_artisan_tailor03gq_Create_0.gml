event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "H1");
occupation = "master";
name = ds_list_find_value(global.npc_constant_name, 74);
scr_selling_loot_category(choose("food", "beverage", "alcohol", "junk"), irandom_range(0, 1));
scr_buying_loot_category("alcohol", "beverage", "medicine", "food", "jewelry", "valuable");
scr_npc_gold_init(10, 40);
trade_tags = "aldor common";
Material_Spec[0] = "cloth";
Material_Spec[1] = "leather";
can_repair = true;
chat = true;
dialog_id = "brynn_artisan";

if (scr_dialogue_complete("artisan_tailor03_note"))
    Repair_Prices_Base -= 0.1;
