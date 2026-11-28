function scr_loot_zombieRestlessHeroNH()
{
    var range = random_range(25, 66);
    
    with (scr_weapon_loot(choose("Mercenary Halberd", "Soldier Halberd", "Sergeant Poleaxe", "Veteran Poleaxe", "Soldier Poleaxe"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
}

enum UnknownEnum
{
    Value_1 = 1
}
