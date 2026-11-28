function scr_buying_loot_price()
{
    for (var i = 0; i < argument_count; i += 2)
        ds_list_replace(buying_loot_category, ds_list_find_index(buying_loot_category, argument[i]) + 1, argument[i + 1]);
}
