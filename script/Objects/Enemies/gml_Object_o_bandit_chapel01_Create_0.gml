event_inherited();
avatar = 7667;
scr_param("Brigand Cutthroat");
scr_create_skill_map("Double_Jab");
scr_create_skill_map("Deadly_Trick");
scr_create_skill_map("Seize_the_Initiative");
scr_create_skill_map("Elusiveness");
scr_create_skill_map("Dash");
scr_create_skill_map("Throw_Dagger");
scr_create_skill_map("Torch_Strike", UnknownEnum.Value_2);
scr_create_skill_passive(6594);
scr_enemy_create_invisible_consum(6185, 40, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 20, choose(1, 2));

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "dagger"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 4);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4129, 4118, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4311, 4473, 4472, 4475, 4480, 4478, 4463, 4462), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(20 + irandom(15), x, y);
    
    scr_loot(choose(4378, 4401), x, y, 2);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 2864, 2066, 1874), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
