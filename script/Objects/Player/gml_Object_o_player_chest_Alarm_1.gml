if (!instance_exists(o_container_parent))
{
    with (scr_container_create(4756))
    {
        if (global.allow_rustybigquiver_testing)
        {
            with (scr_inventory_add_item(9687))
            {
                repeat (2)
                {
                    scr_container_add_new_item(5282);
                    scr_container_add_new_item(5284);
                    scr_container_add_new_item(5283);
                }
            }
            
            with (scr_inventory_add_item(9685))
            {
                repeat (2)
                {
                    scr_container_add_new_item(5277);
                    scr_container_add_new_item(5279);
                    scr_container_add_new_item(5278);
                }
            }
            
            scr_inventory_add_item(5284);
            scr_inventory_add_item(5279);
            
            with (scr_inventory_add_weapon("Peasant Bow", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_weapon("Training Crossbow", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
        }
        
        if (scr_user_owns_dlc(UnknownEnum.Value_0) || 0)
        {
            with (scr_inventory_add_weapon("Hired Blade Cowl", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_weapon("Azure Cape", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 100);
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_6 = 6
}
