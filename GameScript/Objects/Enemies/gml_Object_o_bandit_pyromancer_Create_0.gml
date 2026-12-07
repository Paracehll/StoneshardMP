event_inherited();
scr_param("Brigand Pyromancer");
scr_create_skill_map("Fire_Barrage");
scr_create_skill_map("Flame_Ring");
scr_create_skill_map("Flame_Wave");
scr_create_skill_map("Magma_Rain");
scr_create_skill_map("Melting_Ray");
scr_create_skill_map("Seal_of_Power");
scr_create_skill_passive(1415);
scr_create_skill_passive(6558);
scr_create_skill_passive(6560);
scr_create_skill_passive(6562);
scr_enemy_create_invisible_consum(6185, 50, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 30, choose(1, 2));
scr_enemy_create_invisible_consum(6187, 10, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(4, 4, "2hStaff"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(4, 4, "Ring"), x, y, 12);
    scr_weapon_loot(scr_find_weapon_params(4, 4, "Amulet"), x, y, 12);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4138, 2766, 4133, 7651, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218, 1008), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4311, 4129, 4122, 4118, 4126, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4443, 4462, 4464, 4456), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(30 + irandom(25), x, y);
    
    scr_loot(choose(4356, 3116), x, y, 4);
    scr_loot(scr_get_scroll(true), x, y, 25);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2864, 2066), x, y, 0.75 * ArmorDurability);
};
