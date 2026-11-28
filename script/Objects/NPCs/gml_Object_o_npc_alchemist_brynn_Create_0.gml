event_inherited();
name = ds_list_find_value(global.npc_constant_name, 102);
occupation = "alchemist";
chat = true;
scr_buying_loot_category("armor", "weapon", "valuable", "jewelry", "ingredient", "herb");
scr_buying_loot_object(3066, 1936, 1472, 3569, 1495, 5080, 5091, 5085, 5087, 5093, 5095, 1773, 1620, 4263, 2069, 2874, 862, 4159);
scr_npc_gold_init(750, 1500);
Equipment_Tier_Min = 2;
Equipment_Tier_Max_Base = 2;
Ingredient_BP += 0.3;
Herb_BP += 0.25;
Scroll_BP += 0.25;
Valuable_BP = 0.45;
Equipment_Uncommon_Chance = 15;
Equipment_Rare_Chance = 5;
trade_tags = "magic alchemy";
Buying_Tags = "magic alchemy";
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "T1", "T1", "T1", "T2");
dialog_id = "brynn_alchemist";

do_animation_herbalist = function()
{
    scr_npc_change_animation_idle(13754, irandom_range(20, 30));
    
    if (is_life)
    {
        scr_npc_change_animation(13556);
        scr_audio_play_at(2211, 130);
    }
};

time_period_morning = do_animation_herbalist;
time_period_day = time_period_morning;
time_period_evening = time_period_morning;
