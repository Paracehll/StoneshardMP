event_inherited();
scr_param("Skeleton Halberdier");
max_range = range;
scr_create_skill_map("Piercing_Lunge");
scr_create_skill_map("Nail_Down");
scr_create_skill_map("Seize_the_Initiative");
scr_create_skill_map("Pikemans_Stance");
scr_create_skill_map("Active_Defence");
scr_create_skill_passive(6616);
scr_create_skill_passive(6621);

loot_script = function()
{
    var range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 3, "spear"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 3, "Ring"), x, y, 4);
    scr_weapon_loot(scr_find_weapon_params(3, 3, "Amulet"), x, y, 4);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2934, 7959, 307, 3271), x, y, 0.75 * ArmorDurability);
};
