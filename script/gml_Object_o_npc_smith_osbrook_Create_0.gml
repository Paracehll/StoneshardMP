event_inherited();
id_name = "osbrook_smith";
name = ds_list_find_value(global.npc_constant_name, 16);
occupation = "smith";
rumors = true;
skill_branch_array = [global.maces_tier1];
scr_buying_loot_category("alcohol", "armor", "jewelry", "valuable", "tool", "weapon", "material", "junk");
scr_buying_loot_object(3453);
scr_npc_gold_init(600, 1000);
can_repair = true;
Repair_Prices_Base = 1;
Material_Spec[0] = "metal";
Equipment_Tier_Min = 1;
Equipment_Tier_Max_Base = 1;
Metal_BP_Mod += 0.15;
Coal_BP = 1.1;
Coal_BP_Mod += 0.15;
Commodity_SP_Mod = 2.5;
scr_buying_material_category("gold");
scr_buying_material_category("silver");
scr_buying_material_category("gem");
scr_buying_material_category("metal");
scr_buying_material_category("stone");
swap_target = false;
work_KD = 0;
spawn_x = xx;
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "T1", "H2");
spr_work = 7490;
voice_tag = "npc_smith";
dialog_id = "osbrook_smith";

do_smith_work = function()
{
    if (work_KD > 0)
    {
        if (image_speed > 0)
            work_KD--;
    }
    else
    {
        work_KD = irandom_range(10, 15);
        swap_target = true;
    }
    
    if (!target)
        target = temp_work;
    
    if (scr_tile_distance(id, target) > 0)
    {
        scr_npc_change_sprite_idle(7487);
        
        if (instance_exists(target))
            scr_turn_npc(target.x, target.y);
        
        with (o_blacksmithpart02)
            visible = true;
    }
    else if (target == work && draw_x == x && draw_y == y)
    {
        if (is_life)
        {
            with (target)
                alarm[3] = alarm_3_count;
        }
        
        with (o_blacksmithpart02)
            visible = false;
        
        scr_npc_change_animation(7490);
    }
    else if (target == temp_work && draw_x == x && draw_y == y)
    {
        if (is_life)
        {
            with (target)
                alarm[3] = alarm_3_count;
        }
        
        scr_npc_change_animation(7496);
    }
};

time_period_morning = do_smith_work;
time_period_day = do_smith_work;
ai_script = scr_enemy_choose_state;
scr_create_skill_map("Onslaught");
scr_create_skill_passive(6458);
