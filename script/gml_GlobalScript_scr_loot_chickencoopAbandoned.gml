function scr_loot_chickencoopAbandoned()
{
    repeat (5)
    {
        if (scr_chance_value(100))
            scr_inventory_add_item(2639);
    }
}
