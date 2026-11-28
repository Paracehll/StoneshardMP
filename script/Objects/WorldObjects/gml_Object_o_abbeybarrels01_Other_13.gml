if (!is_execute)
{
    with (scr_container_create(4756))
    {
        repeat (random_range(2, 3))
            scr_inventory_add_item(choose(5182, 5178));
        
        repeat (random_range(1, 2))
            scr_inventory_add_item(choose(5188, 5186, 5191, 5190, 5185));
        
        scr_inventory_add_item(choose(5187, 5179, 5192));
    }
    
    is_execute = true;
}
else
{
    event_user(5);
}
