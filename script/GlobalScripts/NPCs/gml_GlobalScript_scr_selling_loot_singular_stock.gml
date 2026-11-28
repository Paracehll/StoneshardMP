function scr_selling_loot_singular_stock()
{
    for (var i = 0; i < argument_count; i++)
    {
        var _object = argument[i];
        ds_list_add(singular_stock_list, _object);
    }
}
