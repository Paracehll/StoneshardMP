event_inherited();
can_trade_array = [1, 1, 1, 1];
id_name = "osbrook_herbalist";
target = -4;
name = ds_list_find_value(global.npc_constant_name, 10);
scr_buying_loot_category("alcohol", "drug", "ingredient", "jewelry", "valuable", "medicine");
occupation = "herbalist";
scr_npc_gold_init(100, 400);
Restock_Time = 24;
Drug_BP_Mod += 0.2;
Medicine_BP_Mod += 0.2;
Herb_BP += 0.1;
Ingredient_BP += 0.05;
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "H1", "H1", "H1");
voice_tag = "npc_herbalist";

do_animation_herbalist = function()
{
    if (scr_npc_change_animation_idle(7591, irandom_range(20, 30)))
        scr_audio_play_at(564);
    
    if (is_life)
    {
        scr_npc_change_animation(7593);
        scr_audio_play_at(406);
    }
};

time_period_morning = do_animation_herbalist;
time_period_day = do_animation;
time_period_evening = do_animation;
time_period_night = do_sleep;
rumors = true;
dialog_id = "osbrook_herbalist";
