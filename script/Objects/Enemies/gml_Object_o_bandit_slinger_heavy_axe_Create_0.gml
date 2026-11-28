event_inherited();
scr_param("Brigand Heavy Slinger Axe");
ammoCount = irandom_range(10, 12);
scr_enemy_range_define();
reload = true;
arrowTypeSprite = 8758;
arrowTypeUsed = 1939;
arrowTypeDrop = 1939;
isSlingman = true;
scr_create_skill_map("Seize_the_Initiative");
scr_create_skill_passive(494);
scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);
scr_create_skill_map("Pierce_Through_Missile", UnknownEnum.Value_1);
scr_create_skill_map("Suppression", UnknownEnum.Value_1);
scr_create_skill_map("Distracting_Shot", UnknownEnum.Value_1);
scr_create_skill_passive(6496, UnknownEnum.Value_1);
scr_create_skill_passive(6499, UnknownEnum.Value_1);
scr_create_skill_passive(6497, UnknownEnum.Value_1);
scr_create_skill_passive(6502, UnknownEnum.Value_1);
scr_create_skill_map("Crippling_Lunge", UnknownEnum.Value_2);
scr_create_skill_map("Cut_Through", UnknownEnum.Value_2);
scr_create_skill_passive(6442, UnknownEnum.Value_2);
scr_create_skill_passive(6449, UnknownEnum.Value_2);
scr_enemy_create_invisible_consum(6185, 50, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 33, choose(1, 2));
scr_enemy_create_invisible_consum(6187, 5, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 3, "sling"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 3, "axe"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 3, choose("Ring", "Amulet")), x, y, 3, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4138, 2766, 4133, 7651, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218, 1008), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4311, 4129, 4122, 4118, 4126, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4443), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(25 + irandom(20), x, y);
    
    scr_loot(choose(1856), x, y, 5);
    scr_loot(choose(1634), x, y, 2);
    scr_loot(choose(4276, 4285, 4279, 4274, 4275, 4278, 4284, 4501, 4480, 4475, 4478), x, y, 8);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(7959, 307, 3271, 5353, 2934, 3694), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
