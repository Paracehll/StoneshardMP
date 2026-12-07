event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
myfloor_counter = "S1";
myfloor = "S1";
occupation = "huntress";
is_quest = true;
trade_tags = "aldor common";
chat = false;
sex = "female";
ai_script = scr_enemy_choose_state;
time_period_night = do_animation;
quit_location = "r_AldaCabin_Inside";
quit_target = 3247;
show_town = false;
ko_sprite = 16532;
dialog_id = "alda_caravan";
scr_npc_gold_init(50, 200);
scr_selling_loot_category("herb", choose(0, 3));
is_follower = true;
Selling_Prices = 1.15;
Buying_Prices -= 0.1;
Valuable_BP = 0.45;
can_trade_array = [1, 1, 1, 1];
name = ds_list_find_value(global.npc_constant_name, 119);
scr_create_skill_map("Sweep");
scr_create_skill_passive(494);
scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);
scr_create_skill_map("Headshot", UnknownEnum.Value_1);
scr_create_skill_passive(6496, UnknownEnum.Value_1);
scr_create_skill_map("Crippling_Lunge", UnknownEnum.Value_2);
scr_enemy_create_invisible_consum(6185, 40, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 25, choose(1, 2));
scr_enemy_create_invisible_consum(6187, 5, 1);
scr_enemy_range_define();
reload = true;
ammoCount = 30;
tradeLoopToEndAnimation = false;

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
