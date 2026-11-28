function scr_loot_weaponstand03()
{
    if (scr_chance_value(100))
    {
        with (scr_inventory_add_weapon("Peasant Bow", UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(60, 85));
        
        with (scr_inventory_add_weapon("Training Crossbow", UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(60, 85));
    }
    
    if (scr_chance_value(100))
        scr_inventory_add_item(5277);
    
    if (scr_chance_value(100))
        scr_inventory_add_item(5282);
}

enum UnknownEnum
{
    Value_1 = 1
}
