event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
myfloor_counter = "S1";
myfloor = "S1";
occupation = "bodyguard";
name = ds_list_find_value(global.npc_constant_name, 117);
is_water_ignore = true;
scr_npc_lines_verren_caravan_hiring_leif_perpare_merc();
can_trade_array = [0, 0, 0, 0];
chat = false;
show_faction = false;
ai_script = scr_enemy_choose_state;
time_period_night = do_animation;
scr_create_skill_map("Cleave");
scr_create_skill_map("Seize_the_Initiative");
scr_create_skill_map("Raise_Shield");
scr_create_skill_map("Ram");

loot_script = function()
{
    var range = random_range(30, 60);
    
    if (scr_chance_value(75))
    {
        with (scr_weapon_loot(scr_find_weapon_params(2, 2, "sword"), x, y, 100, UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", range);
    }
    else
    {
        with (scr_weapon_loot("Brigand Blade", x, y, 100, UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", range);
    }
    
    range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "shield"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 4);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4129, 4118, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4311), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(20 + irandom(15), x, y);
    
    scr_loot(choose(4363), x, y, 2);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(3443, 5353, 7959, 307), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
