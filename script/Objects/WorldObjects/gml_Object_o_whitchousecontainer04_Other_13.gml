if (!is_execute)
{
    with (scr_container_create(4756))
    {
        repeat (random_range(1, 2))
            scr_inventory_add_item(scr_get_scroll(false));
        
        repeat (irandom_range(1, 3))
            scr_inventory_add_item(choose(5196, 5184, 5021, 5017));
    }
    
    is_execute = true;
    
    with (o_npc_witch)
        instance_destroy();
}
else
{
    event_user(5);
}
