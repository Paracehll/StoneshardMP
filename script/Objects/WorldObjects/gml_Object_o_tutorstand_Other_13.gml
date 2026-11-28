if (!is_execute)
{
    with (scr_container_create(4756))
    {
        if (scr_chance_value(100))
        {
            with (scr_inventory_add_weapon(choose("War Scythe"), UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_weapon(choose("Peasant Bow"), UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            scr_inventory_add_item(5277);
            
            with (scr_inventory_add_weapon(choose("Homemade Blade"), UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_weapon(choose("Cammock"), UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_weapon(choose("Peasant Hatchet"), UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_weapon(choose("Oaken Shield"), UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
        }
    }
    
    is_execute = true;
}
else
{
    event_user(5);
}

enum UnknownEnum
{
    Value_1 = 1
}
