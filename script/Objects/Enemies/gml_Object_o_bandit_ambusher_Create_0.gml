scr_enemy_choose_sprite([8082, 8088, 8099]);
event_inherited();
scr_param("Brigand Ambusher");
ammoCount = irandom_range(10, 12);
scr_enemy_range_define();
reload = true;
crossbowIsLoaded = false;
isCrossbowmanEnemy = true;
arrowTypeSprite = 4789;
arrowTypeUsed = 5302;
arrowTypeDrop = 4552;
scr_create_skill_map("Sweep");
scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);
scr_create_skill_passive(6573, UnknownEnum.Value_1);
scr_create_skill_passive(6496, UnknownEnum.Value_1);
scr_create_skill_passive(494, UnknownEnum.Value_1);
scr_create_skill_passive(6499, UnknownEnum.Value_1);
scr_create_skill_map("Cleave", UnknownEnum.Value_2);
scr_create_skill_passive(6434, UnknownEnum.Value_2);
scr_enemy_create_invisible_consum(6185, 40, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 20, choose(1, 2));

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "crossbow"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "sword"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 4);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4129, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4311, 4122), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(20 + irandom(15), x, y);
    
    scr_loot(choose(4276, 4285, 4279, 4274, 4275, 4278, 4284, 4501, 4480, 4475, 4478, 4113, 4114, 4107), x, y, 6);
    scr_loot(choose(4393), x, y, 2);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(3443, 5353, 2934, 3694, 7959, 307), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
