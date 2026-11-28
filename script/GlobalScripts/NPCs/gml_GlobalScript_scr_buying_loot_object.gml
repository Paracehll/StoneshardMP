function scr_buying_loot_object()
{
    for (var i = 0; i < argument_count; i++)
    {
        var _object = argument[i];
        ds_list_add(buying_loot_object, _object, 0);
    }
}
