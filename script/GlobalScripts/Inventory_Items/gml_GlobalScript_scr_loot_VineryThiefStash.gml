function scr_loot_VineryThiefStash()
{
    with (scr_inventory_add_item(7022))
    {
        if (is_numeric(data) && ds_exists(data, ds_type_map))
            ds_map_set(data, "vineryThiefIndicator", true);
    }
}
