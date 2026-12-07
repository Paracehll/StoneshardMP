event_inherited();
scr_param("Hired Sorcerer Electro");
scr_create_skill_map("Discharge");
scr_create_skill_map("Short_Circuit");
scr_create_skill_map("Impulse");
scr_create_skill_passive(9196);
scr_create_skill_passive(1415);
scr_enemy_create_invisible_consum(6185, 40, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 20, choose(1, 2));
scr_enemy_create_invisible_consum(6187, 5, 1);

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
