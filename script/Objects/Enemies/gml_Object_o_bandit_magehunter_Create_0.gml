scr_enemy_choose_sprite([13010, 16582]);
event_inherited();
scr_param("Brigand Magehunter");
scr_create_skill_map("Advance");
scr_create_skill_map("Dash");
scr_create_skill_map("Seal_of_Shackles");
scr_create_skill_map("Seal_of_Cleansing");
scr_create_skill_map("Net_Throw");
scr_create_skill_passive(1415);
scr_create_skill_passive(6594);
scr_create_skill_passive(1037);
scr_create_skill_passive(6587);
scr_create_skill_passive(6590);
scr_enemy_create_invisible_consum(6185, 40, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 25, choose(1, 2));
scr_enemy_create_invisible_consum(6187, 10, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 3, "sword"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 3, choose("Ring", "Amulet")), x, y, 10))
        scr_inv_atr_set("Duration", range);
    
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4138, 2766, 4133, 7651, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218, 1008), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4311, 4129, 4122, 4118, 4126, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4443), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(25 + irandom(20), x, y);
    
    scr_loot(choose(4363, 3116), x, y, 4);
    scr_loot(scr_get_scroll(true), x, y, 15);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(7959, 307, 5353, 2934, 3694, 2864, 2066, 1874), x, y, 0.75 * ArmorDurability);
};
