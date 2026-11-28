if (!is_execute)
{
    with (scr_container_create(4756))
    {
        scr_inventory_add_item(5257);
        scr_inventory_add_item(5255);
        scr_inventory_add_weapon("Witch Hat", UnknownEnum.Value_6);
        scr_inventory_add_weapon("Fang Amulet");
        
        repeat (random_range(1, 2))
            scr_inventory_add_item(scr_get_scroll(false));
        
        with (scr_inventory_add_weapon(choose("Witch Staff"), UnknownEnum.Value_6))
            scr_inv_atr_set("Duration", irandom_range(35, 60));
        
        scr_inventory_add_item(4827);
    }
    
    with (o_npc_witch)
        instance_destroy();
    
    is_execute = true;
}
else
{
    event_user(5);
}

enum UnknownEnum
{
    Value_6 = 6
}
