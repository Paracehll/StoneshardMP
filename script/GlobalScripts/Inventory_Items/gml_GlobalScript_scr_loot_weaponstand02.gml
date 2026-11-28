function scr_loot_weaponstand02()
{
    if (scr_chance_value(100))
    {
        with (scr_inventory_add_weapon("Peasant Hatchet", UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(60, 85));
        
        with (scr_inventory_add_weapon("War Scythe", UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(60, 85));
        
        with (scr_inventory_add_weapon("Peasant Scythe", UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", irandom_range(60, 85));
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
