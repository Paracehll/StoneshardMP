event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
myfloor_counter = "S1";
myfloor = "S1";
name = ds_list_find_value(global.npc_constant_name, 116);
occupation = "bodyguard";
can_trade_array = [0, 0, 0, 0];
chat = false;
show_faction = false;
ai_script = scr_enemy_choose_state;
time_period_night = do_animation;
is_water_ignore = true;
scr_npc_lines_verren_caravan_hiring_leif_perpare_merc();
scr_create_skill_map("Fire_Barrage");
scr_create_skill_map("Discharge");
scr_create_skill_map("Seal_of_Power");
scr_create_skill_map("Hail_of_Blows");

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "2hStaff"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, "Ring"), x, y, 6);
    scr_weapon_loot(scr_find_weapon_params(2, 2, "Amulet"), x, y, 6);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4129, 4118, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4311, 4456), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(20 + irandom(15), x, y);
    
    scr_loot(scr_get_scroll(true), x, y, 15);
    scr_loot(choose(653, 8805, 4256), x, y, 4);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 2864), x, y, 0.75 * ArmorDurability);
};
