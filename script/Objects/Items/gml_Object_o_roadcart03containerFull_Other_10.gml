if (!is_execute)
{
    with (scr_container_create(4756))
    {
        var cat1, cat2;
        
        repeat (random_range(2, 3))
        {
            cat1 = choose(5213, 5214, 5215, 5209, 5217, 5218);
            cat2 = choose(5056, 5057, 5050, 5048, 5053, 175);
        }
        
        scr_inventory_add_item(4776, id, 5 + irandom(15));
        scr_inventory_add_item(choose(cat1, cat2));
        scr_inventory_add_item(4776, id, irandom_range(5, 15));
        scr_inventory_add_item(4776, id, 10 + irandom(5));
    }
    
    is_execute = true;
}
else
{
    event_user(5);
}
