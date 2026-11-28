event_inherited();
scr_param("Skeleton Ranger");
scr_enemy_range_define();
reload = true;
ammoCount = irandom_range(8, 12);
scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);
scr_create_skill_passive(6499, UnknownEnum.Value_1);
scr_create_skill_map("Cleave", UnknownEnum.Value_2);

loot_script = function()
{
    var range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "bow"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 2, "sword"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, "Ring"), x, y, 3);
    scr_weapon_loot(scr_find_weapon_params(2, 2, "Amulet"), x, y, 3);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(3443, 3443), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
