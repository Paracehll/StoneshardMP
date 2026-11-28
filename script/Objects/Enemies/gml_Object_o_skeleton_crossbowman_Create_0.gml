event_inherited();
scr_param("Skeleton Crossbowman");
arrowTypeSprite = 4789;
arrowTypeUsed = 5302;
arrowTypeDrop = 4552;
scr_enemy_range_define();
reload = true;
crossbowIsLoaded = false;
isCrossbowmanEnemy = true;
ammoCount = irandom_range(10, 14);
scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);
scr_create_skill_map("Long_Range_Shot", UnknownEnum.Value_1);
scr_create_skill_map("Suppression", UnknownEnum.Value_1);
scr_create_skill_passive(6499, UnknownEnum.Value_1);
scr_create_skill_passive(6502, UnknownEnum.Value_1);
scr_create_skill_map("Cleave", UnknownEnum.Value_2);
scr_create_skill_passive(6434, UnknownEnum.Value_2);

loot_script = function()
{
    var range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 3, "crossbow"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 3, "sword"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 3, "Ring"), x, y, 4);
    scr_weapon_loot(scr_find_weapon_params(3, 3, "Amulet"), x, y, 4);
    
    if (scr_chance_value(5, 1))
        scr_loot(choose(4114), x, y, 100);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(307, 7959), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
