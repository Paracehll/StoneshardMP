event_inherited();
__dsDebuggerListClear(myfloor_list);
time_period_morning = do_animation;
time_period_day = do_animation;
time_period_evening = do_animation;
time_period_night = do_animation;
can_give_contract = true;

if (room == r_NewOrchard)
{
    target_array = [244370, 244370, 244370, 244370];
    ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
}
else
{
    target_array = [121265, 121265, 121265, 121265];
    ds_list_add(myfloor_list, "H1", "H1", "H1", "H1");
}

village_index = 2;
occupation = "official";
name = ds_list_find_value(global.npc_constant_name, 112);
trade_tags = "aldor common";
chat = true;
avatar = 10268;
dialog_id = "mannshire_official";
town = "Mannshire";
