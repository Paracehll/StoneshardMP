event_inherited();
scr_param("Brigand Mancatcher");
scr_create_skill_map("Nail_Down");
scr_create_skill_map("Seize_the_Initiative");
scr_create_skill_map("Dash");
scr_create_skill_map("Net_Throw");
scr_create_skill_map("Sic_Em");
scr_enemy_create_invisible_consum(6185, 25, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 15, 1);

loot_script = function()
{
    var range = random_range(30, 60);
    
    with (scr_weapon_loot(choose("Mancatcher"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 2, choose("Ring", "Amulet")), x, y, 3, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4144, 8701, 4143, 7354, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4129, 4454, 4446, 3098, 4452, 4477, 4311, 11, 4480, 4475), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(15 + irandom(25), x, y);
    
    scr_loot(choose(4412, 4400), x, y, 2);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 3443, 2864, 5353), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
