event_inherited();
scr_param("Brigand Poacher");
ammoCount = irandom_range(6, 8);
scr_enemy_range_define();
reload = true;
scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);
scr_enemy_create_invisible_consum(6185, 5, 1);

loot_script = function()
{
    var range = irandom_range(25, 55);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 1, "bow"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(25, 55);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 1, "mace"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 2, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4144, 8701, 4143, 7354, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4129, 4454, 4446, 3098, 4452, 4311), x, y, 5);
    scr_loot(choose(4276, 4285, 4279, 4274, 4275, 4501, 4480, 4475, 4478, 4477, 4107), x, y, 4);
    
    if (scr_chance_value(10, 1))
        scr_money_out(1 + irandom(5), x, y);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 3443), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
