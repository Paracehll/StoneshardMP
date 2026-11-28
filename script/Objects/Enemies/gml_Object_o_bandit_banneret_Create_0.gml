scr_enemy_choose_sprite([13169, 16344]);
event_inherited();
scr_param("Brigand Banneret");
scr_create_skill_map("Nail_Down");
scr_create_skill_map("Raise_the_Banner");
scr_create_skill_map("Seize_the_Initiative");
scr_create_skill_map("Instigate");
scr_create_skill_passive(6616);
scr_create_skill_passive(6591);
scr_create_skill_passive(6624);
scr_create_skill_passive(6580);
scr_enemy_create_invisible_consum(6185, 50, choose(2, 4));
scr_enemy_create_invisible_consum(6186, 50, choose(1, 2));
scr_enemy_create_invisible_consum(6187, 5, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 3, "spear"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 3, choose("Ring", "Amulet")), x, y, 5, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4138, 2766, 4133, 7651, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218, 1008), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4311, 4129, 4122, 4118, 4126, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4443), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(25 + irandom(20), x, y);
    
    scr_loot(choose(4420), x, y, 2);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(3443, 5353, 7959, 307), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
