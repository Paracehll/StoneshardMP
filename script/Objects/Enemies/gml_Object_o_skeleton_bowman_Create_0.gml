event_inherited();
scr_param("Skeleton Bowman");
scr_enemy_range_define();
reload = true;
ammoCount = irandom_range(7, 9);
scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);

loot_script = function()
{
    var range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 1, "bow"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 1, "sword"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 2, "Ring"), x, y, 2);
    scr_weapon_loot(scr_find_weapon_params(1, 2, "Amulet"), x, y, 2);
    
    if (scr_chance_value(5, 1))
        scr_loot(choose(4107), x, y, 100);
};

enum UnknownEnum
{
    Value_1 = 1
}
