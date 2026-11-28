function scr_loot_weaponstand04()
{
    if (scr_chance_value(100))
    {
        with (scr_inventory_add_weapon(choose("Cudgel"), UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(60, 85));
    }
    
    if (scr_chance_value(100))
    {
        with (scr_inventory_add_weapon(choose("Cammock"), UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(60, 85));
    }
    
    if (scr_chance_value(100))
    {
        with (scr_inventory_add_weapon(choose("Peasant Spear"), UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(60, 85));
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
