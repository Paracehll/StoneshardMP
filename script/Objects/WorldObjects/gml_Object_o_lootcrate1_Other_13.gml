if (!is_execute)
{
    with (scr_container_create(4756))
    {
        repeat (4)
            scr_inventory_add_item(5186);
        
        repeat (2)
            scr_inventory_add_item(5178);
        
        repeat (2)
            scr_inventory_add_item(5182);
        
        scr_inventory_add_item(5191);
        scr_inventory_add_item(5188);
    }
    
    is_execute = true;
}
else
{
    event_user(5);
}
