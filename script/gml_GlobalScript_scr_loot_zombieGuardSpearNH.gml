function scr_loot_zombieGuardSpearNH()
{
    var range = random_range(5, 50);
    
    with (scr_weapon_loot(choose("Militia Spear", "Peasant Spear"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
    {
        if (scr_chance_value(20, 1))
            scr_loot(choose(3443, 5353, 7959, 307), x, y, 100);
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
