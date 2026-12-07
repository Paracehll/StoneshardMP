event_inherited();
scr_param("Skeleton Armorbreaker");
scr_create_skill_map("Armor_Break");
scr_create_skill_map("Raise_Shield");
scr_create_skill_map("Breakthrough");
scr_create_skill_map("Ram");
scr_create_skill_passive(6523);
scr_create_skill_passive(6458);
scr_create_skill_passive(6520);

loot_script = function()
{
    var range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 3, "sword"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 3, "shield"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 3, "Ring"), x, y, 4);
    scr_weapon_loot(scr_find_weapon_params(3, 3, "Amulet"), x, y, 4);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2934, 7959, 307, 3271), x, y, 0.75 * ArmorDurability);
};
