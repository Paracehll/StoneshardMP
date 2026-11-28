function scr_loot_weaponstand01OrderPrison()
{
    if (scr_chance_value(100))
    {
        with (scr_inventory_add_weapon(choose("Heater Shield E"), UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(35, 60));
        
        with (scr_inventory_add_weapon(choose("Heater Shield D"), UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(35, 60));
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
