event_inherited();
scr_param("Brigand Huntmaster");
ammoCount = irandom_range(15, 20);
scr_enemy_range_define();
reload = true;
crossbowIsLoaded = false;
isCrossbowmanEnemy = true;
arrowTypeSprite = 4789;
arrowTypeUsed = 5302;
arrowTypeDrop = 4552;
scr_create_skill_map("Net_Throw");
scr_create_skill_map("Sic_Em");
scr_create_skill_map("Dash");
scr_create_skill_passive(494);
scr_create_skill_passive(6575);
scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);
scr_create_skill_map("Headshot", UnknownEnum.Value_1);
scr_create_skill_map("Hunters_Mark", UnknownEnum.Value_1);
scr_create_skill_passive(6496, UnknownEnum.Value_1);
scr_create_skill_passive(6502, UnknownEnum.Value_1);
scr_create_skill_passive(6499, UnknownEnum.Value_1);
scr_create_skill_passive(6497, UnknownEnum.Value_1);
scr_create_skill_map("Cut_Through", UnknownEnum.Value_2);
scr_create_skill_map("Crippling_Lunge", UnknownEnum.Value_2);
scr_create_skill_passive(6442, UnknownEnum.Value_2);
scr_create_skill_passive(6449, UnknownEnum.Value_2);
scr_enemy_create_invisible_consum(6185, 50, choose(1, 3));
scr_enemy_create_invisible_consum(6186, 33, choose(1, 2));
scr_enemy_create_invisible_consum(6187, 20, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 4, "crossbow"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 4, "axe"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 4, choose("Ring", "Amulet")), x, y, 10);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4138, 2766, 4133, 7651, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218, 1008), x, y, 15);
    scr_loot(choose(4451, 4447, 4450, 4311, 4129, 4122, 4118, 4126, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4443), x, y, 15);
    
    with (scr_loot(choose(4260), x, y, 66))
        scr_container_add_gold(75 + irandom(75));
    
    scr_loot(choose(4393, 1634), x, y, 5);
    scr_loot(choose(4114, 4115, 4116), x, y, 10);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(307, 3271, 3364, 3694), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
