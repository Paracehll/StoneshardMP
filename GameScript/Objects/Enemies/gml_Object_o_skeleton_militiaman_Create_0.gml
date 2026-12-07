event_inherited();
scr_param("Skeleton Militiaman");
scr_create_skill_map("Cut_Through");
scr_create_skill_map("Raise_Shield");
scr_create_skill_map("Ram");
scr_create_skill_passive(6523);
scr_create_skill_passive(6449);

loot_script = function()
{
    var range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "axe"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "shield"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, "Ring"), x, y, 3);
    scr_weapon_loot(scr_find_weapon_params(2, 2, "Amulet"), x, y, 3);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(307), x, y, 0.75 * ArmorDurability);
};
