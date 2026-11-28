event_inherited();
__dsDebuggerListClear(myfloor_list);

if (room == r_TheDrunkenWoodsmanTavern)
    ds_list_add(myfloor_list, "H1", "H1", "H1", "H1");
else
    ds_list_add(myfloor_list, "S1", "S1", "S1", "H1");

time_period_morning = do_animation;
time_period_day = do_animation;
time_period_evening = do_animation;
time_period_night = do_animation;
can_give_contract = true;

if (room == r_Osbrookmill)
    target_array = [113857, 113857, 113857, 113857];
else
    target_array = [241322, 241322, 241322, 241322];

village_index = 1;
occupation = "official";
name = ds_list_find_value(global.npc_constant_name, 112);
scr_selling_loot_category(choose("food", "beverage", "alcohol", "junk"), irandom_range(0, 1));
scr_buying_loot_category("alcohol", "beverage", "medicine", "food", "jewelry", "valuable");
trade_tags = "aldor common";
chat = true;
avatar = 12540;
dialog_id = "osbrook_official";
