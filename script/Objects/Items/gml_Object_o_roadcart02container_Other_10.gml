if (!is_execute)
{
    with (scr_container_create(4756))
    {
        repeat (random_range(1, 3))
            scr_inventory_add_item(choose(5058));
        
        repeat (random_range(2, 3))
            scr_inventory_add_item(choose(5269));
        
        repeat (random_range(2, 3))
            scr_inventory_add_item(choose(5251));
        
        repeat (random_range(1, 2))
            scr_inventory_add_item(choose(5265));
        
        repeat (random_range(1, 2))
        {
            with (scr_inventory_add_weapon(choose("Shortsword", "Watchman Sword"), UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", irandom_range(50, 100));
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
