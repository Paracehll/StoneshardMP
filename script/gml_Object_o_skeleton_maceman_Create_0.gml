event_inherited();
scr_param("Skeleton Maceman");
scr_create_skill_map("Raise_Shield");
scr_create_skill_map("Armor_Break");

loot_script = function()
{
    var range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 2, "mace"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 2, "shield"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 2, "Ring"), x, y, 2);
    scr_weapon_loot(scr_find_weapon_params(1, 2, "Amulet"), x, y, 2);
};
