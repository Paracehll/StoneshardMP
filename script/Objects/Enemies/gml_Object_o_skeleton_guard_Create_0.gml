event_inherited();
scr_param("Skeleton Guard");
max_range = range;
scr_create_skill_map("Piercing_Lunge");
scr_create_skill_map("Nail_Down");
scr_create_skill_map("Seize_the_Initiative");
scr_create_skill_passive(6621);
scr_create_skill_passive(6624);

loot_script = function()
{
    var range = irandom_range(5, 35);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "spear"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, "Ring"), x, y, 3);
    scr_weapon_loot(scr_find_weapon_params(2, 2, "Amulet"), x, y, 3);
    scr_loot(4473, x, y, 5);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(307), x, y, 0.75 * ArmorDurability);
};
