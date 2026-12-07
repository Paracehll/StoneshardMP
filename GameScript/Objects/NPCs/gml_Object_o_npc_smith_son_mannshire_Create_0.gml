event_inherited();
id_name = "mannshire_smith_son";
swap_target = false;
work_KD = 0;
spawn_x = xx;
idle_state = false;
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "H1");
swap_when_is_life = true;
town = "Mannshire";
name = ds_list_find_value(global.npc_constant_name, 25);
can_trade_array = [1, 1, 0, 0];
scr_buying_loot_category("alcohol", "armor", "ammo", "jewelry", "valuable", "tool", "weapon", "material");
Equipment_Tier_Min = 1;
Equipment_Tier_Max_Base = 1;
Selling_Prices = 1.1;
scr_npc_gold_init(25, 100);
scr_buying_material_category("gold");
scr_buying_material_category("silver");
scr_buying_material_category("gem");
scr_buying_material_category("metal");
chat = false;
occupation = "apprentice";
can_repair = true;
Repair_Prices_Base = 1.15;
Material_Spec[0] = "metal";
avatar = 7524;
voice_tag = "npc_smith";
work_sound_1 = __dsDebuggerListCreate();
work_sound_2 = __dsDebuggerListCreate();
ds_list_add(work_sound_1, 783, 784, 785);
ds_list_add(work_sound_2, 786, 787, 788);
ds_map_add(questions_close_map, "aboutmannshire_smith_pc", true);
ds_map_add(questions_close_map, "aboutmannshire_tailor_pc", true);

do_smith_work = function()
{
    if (work_KD > 0)
    {
        if (image_speed > 0)
            work_KD--;
    }
    else
    {
        work_KD = irandom_range(20, 30);
        swap_target = true;
    }
    
    if (!target)
        target = temp_work;
    
    if (scr_tile_distance(id, target) > 0)
    {
        scr_npc_change_sprite_idle();
        audio_stop_sound(work_sound);
        scr_turn_npc(target.x, target.y);
    }
    else if (target == work && draw_x == x && draw_y == y)
    {
        if (is_life)
            scr_npc_animation_sound(work_sound_1);
        
        scr_npc_change_animation(7520, 1);
        depth_add = -10;
    }
    else if (target == temp_work && draw_x == x && draw_y == y)
    {
        if (is_life)
            scr_npc_animation_sound(work_sound_2);
        
        scr_npc_change_animation(7519, 1);
        depth_add = -10;
    }
};

time_period_morning = do_smith_work;
time_period_day = do_smith_work;
ai_script = scr_enemy_choose_state;
