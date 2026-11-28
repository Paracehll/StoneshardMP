function scr_loot_leprosoriumCart()
{
    repeat (random_range(5, 7))
    {
        var cat1 = choose(5218, 5186, 5182, 5183, 5084);
        var cat2 = choose(4958, 4994, 4951, 4944);
        scr_inventory_add_item(choose(cat1, cat2));
    }
}
