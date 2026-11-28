function scr_loot_zombieSoldierMaceNH()
{
    var range = irandom_range(5, 50);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 3, "mace"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(5, 50);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 3, "shield"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
    {
        if (scr_chance_value(20, 1))
            scr_loot(choose(7959, 307), x, y, 100);
    }
}
