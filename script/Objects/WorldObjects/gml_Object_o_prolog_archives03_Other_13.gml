if (!is_execute)
{
    with (scr_container_create(4756))
    {
        repeat (1)
            scr_inventory_add_item(5222);
    }
    
    is_execute = true;
}
else
{
    event_user(5);
}
