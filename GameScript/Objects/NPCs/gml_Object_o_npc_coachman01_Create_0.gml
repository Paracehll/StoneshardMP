event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "H1", "H1", "H1", "H1");
time_period_morning = do_animation;
time_period_day = do_animation;
time_period_evening = do_animation;
time_period_night = do_animation;
occupation = "guard";
scr_selling_loot_category(choose("food", "beverage", "alcohol", "junk"), irandom_range(0, 1));
scr_buying_loot_category("alcohol", "beverage", "medicine", "food", "jewelry", "valuable");
trade_tags = "aldor common";
depth_add = -5;
chat = true;

with (npc_target)
    npc_sprite = 12601;

idle_state = false;
avatar = 5209;
ai_script = scr_enemy_choose_state;
