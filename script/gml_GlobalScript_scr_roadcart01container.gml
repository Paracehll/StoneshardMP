function scr_roadcart01container()
{
    repeat (random_range(1, 2))
    {
        scr_inventory_add_item(choose(5182, 5178));
        scr_inventory_add_item(choose(5188, 5186, 5191, 5190, 5196));
    }
    
    if (scr_chance_value(25, 1))
        scr_inventory_add_item(choose(5187, 5179, 5192, 5177));
}
