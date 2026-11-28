scr_enemy_choose_sprite([6705, 7864]);
event_inherited();
scr_param("Brigand Arbalester");
ammoCount = irandom_range(14, 20);
scr_enemy_range_define();
reload = true;
crossbowIsLoaded = false;
isCrossbowmanEnemy = true;
arrowTypeSprite = 4789;
arrowTypeUsed = 5302;
arrowTypeDrop = 4552;
scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);
scr_create_skill_map("Suppression", UnknownEnum.Value_1);
scr_create_skill_map("Headshot", UnknownEnum.Value_1);
scr_create_skill_map("Distracting_Shot", UnknownEnum.Value_1);
scr_create_skill_map("Sweep");
scr_create_skill_map("Seize_the_Initiative");
scr_create_skill_passive(494);
scr_create_skill_passive(6573);
scr_create_skill_passive(6496, UnknownEnum.Value_1);
scr_create_skill_passive(6502, UnknownEnum.Value_1);
scr_create_skill_passive(6499, UnknownEnum.Value_1);
scr_create_skill_passive(6497, UnknownEnum.Value_1);
scr_create_skill_map("Raise_Shield", UnknownEnum.Value_2);
scr_create_skill_map("Cleave", UnknownEnum.Value_2);
scr_create_skill_passive(6520, UnknownEnum.Value_2);
scr_create_skill_passive(6436, UnknownEnum.Value_2);
scr_enemy_create_invisible_consum(6185, 50, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 30, choose(1, 2));
scr_enemy_create_invisible_consum(6187, 10, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(4, 4, "crossbow"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(4, 4, "sword"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(4, 4, "shield"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 4, choose("Ring", "Amulet")), x, y, 5, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4138, 2766, 4133, 7651, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218, 1008), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4311, 4129, 4122, 4118, 4126, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4443), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(30 + irandom(25), x, y);
    
    scr_loot(choose(1634), x, y, 3);
    scr_loot(choose(4114, 4115, 4116), x, y, 10);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(7959, 307, 5353, 2934, 3694), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
