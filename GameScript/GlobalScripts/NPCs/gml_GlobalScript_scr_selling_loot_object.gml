function scr_selling_loot_object()
{
    __dsDebuggerListClear(selling_loot_object);
    
    for (var i = 0; i < argument_count; i += 2)
    {
        var _object = argument[i];
        var _count = argument[i + 1];
        ds_list_add(selling_loot_object, _object, _count * 2);
    }
}
