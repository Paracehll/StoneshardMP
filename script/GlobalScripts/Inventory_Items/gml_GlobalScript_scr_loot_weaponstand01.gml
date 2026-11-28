function scr_loot_weaponstand01()
{
    if (scr_chance_value(100))
    {
        with (scr_inventory_add_weapon(choose("Board Shield"), UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(60, 85));
        
        with (scr_inventory_add_weapon(choose("Homemade Blade"), UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(60, 85));
        
        with (scr_inventory_add_weapon(choose("Big Club"), UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(60, 85));
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
