if (!is_execute)
{
    with (scr_container_create(4756))
    {
        repeat (random_range(1, 2))
            scr_inventory_add_item(choose(5147, 5151, 5148, 5152, 5196, 5156, 5159, 5161, 5163));
    }
    
    is_execute = true;
    
    with (o_npc_witch)
        instance_destroy();
}
else
{
    event_user(5);
}
