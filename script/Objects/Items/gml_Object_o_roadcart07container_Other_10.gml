if (!is_execute)
{
    with (scr_container_create(4756))
    {
        repeat (random_range(1, 2))
        {
            var cat1 = choose(5213, 5214, 5209, 5218);
            var cat2 = choose(5056, 5057, 5053);
            scr_inventory_add_item(4776, id, irandom_range(1, 3));
            scr_inventory_add_item(choose(cat1, cat2));
            scr_inventory_add_item(4776, id, 5 + irandom(5));
            scr_inventory_add_item(4776, id, 1 + irandom(3));
        }
    }
    
    is_execute = true;
}
else
{
    event_user(5);
}
