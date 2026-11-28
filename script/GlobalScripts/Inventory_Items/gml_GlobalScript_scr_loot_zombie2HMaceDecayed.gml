function scr_loot_zombie2HMaceDecayed()
{
    var range = irandom_range(5, 50);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 4, "2hmace"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
    {
        if (scr_chance_value(20, 1))
            scr_loot(choose(7959, 307, 3271), x, y, 100);
    }
}
