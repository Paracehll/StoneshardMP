function scr_loot_zombieAxeNH()
{
    var range = random_range(5, 50);
    
    with (scr_weapon_loot(choose("Peasant Hatchet", "Makeshift Axe", "Felling Axe"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
    {
        if (scr_chance_value(20, 1))
            scr_loot(choose(2320), x, y, 100);
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
