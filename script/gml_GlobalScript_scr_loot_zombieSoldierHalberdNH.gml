function scr_loot_zombieSoldierHalberdNH()
{
    var range = irandom_range(20, 55);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 4, "spear"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(7959, 307, 3271, 3271, 2934), x, y, 0.75 * ArmorDurability);
}
