event_inherited();
id_name = "mannshire_smith";
idle_state = false;
swap_target = false;
work_KD = 0;
spawn_x = xx;
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "T1", "H1");
swap_when_is_life = true;
name = ds_list_find_value(global.npc_constant_name, 24);
town = "Mannshire";
can_trade_array = [1, 1, 0, 0];
occupation = "smith";
scr_buying_loot_category("alcohol", "armor", "jewelry", "valuable", "tool", "weapon", "material", "junk");
scr_buying_loot_object(3453);
scr_npc_gold_init(800, 1200);
Equipment_Tier_Min = 1;
Equipment_Tier_Max_Base = 2;
Selling_Prices = 1.15;
Metal_BP_Mod += 0.15;
Coal_BP = 1.1;
Coal_BP_Mod += 0.15;
Commodity_SP_Mod = 2.5;
scr_buying_material_category("gold");
scr_buying_material_category("silver");
scr_buying_material_category("gem");
scr_buying_material_category("metal");
scr_buying_material_category("stone");
can_repair = true;
Repair_Prices_Base = 1.1;
Material_Spec[0] = "metal";
avatar = 7516;
voice_tag = "npc_smith";
work_sound_1 = __dsDebuggerListCreate();
work_sound_2 = __dsDebuggerListCreate();
ds_list_add(work_sound_1, 772, 773, 775, 777);
ds_list_add(work_sound_2, 778, 780, 781, 782);
ds_map_add(questions_close_map, "aboutmannshire_smith_pc", true);
dialog_id = "mannshire_smith";

do_smith_work = function()
{
    target = work;
    
    if (instance_exists(o_npc_smith_son_mannshire))
    {
        if (o_npc_smith_son_mannshire.target == o_npc_smith_son_mannshire.temp_work)
            target = temp_work;
    }
    
    if (scr_tile_distance(id, target) > 0)
    {
        audio_stop_sound(work_sound);
        scr_npc_change_sprite_idle();
        scr_turn_npc(target.x, target.y);
    }
    else if (target == work && draw_x == x && draw_y == y)
    {
        depth_add = 0;
        
        if (is_life)
            scr_npc_animation_sound(work_sound_1);
        
        scr_npc_change_animation(7506, 1);
    }
    else if (target == temp_work && draw_x == x && draw_y == y)
    {
        depth_add = -15;
        
        if (is_life)
            scr_npc_animation_sound(work_sound_2);
        
        scr_npc_change_animation(7507, 1);
    }
};

time_period_morning = do_smith_work;
time_period_day = do_smith_work;
ai_script = scr_enemy_choose_state;
skill_branch_array = [global.greatmaces_tier1];
rumors = true;
