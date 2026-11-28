function scr_locationRoomEntityHashListGenerate(arg0, arg1)
{
    var _entityDataListSize = ds_list_size(arg1);
    __dsDebuggerListClear(arg0);
    
    for (var _i = 0; _i < _entityDataListSize; _i++)
    {
        var _entityDataMap = ds_list_find_value(arg1, _i);
        ds_list_add(arg0, ds_map_find_value_ext(_entityDataMap, "roomEntityHash", "N/A"));
    }
    
    return arg0;
}
