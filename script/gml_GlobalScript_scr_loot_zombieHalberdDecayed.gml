function scr_loot_zombieHalberdDecayed()
{
    var range = random_range(1, 30);
    
    with (scr_weapon_loot(choose("Militia Halberd", "Soldier Halberd", "Mercenary Halberd"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
    {
        if (scr_chance_value(20, 1))
            scr_loot(choose(7959, 307, 3271), x, y, 100);
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
