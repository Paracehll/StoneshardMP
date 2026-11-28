function scr_locationGet(arg0, arg1 = false)
{
    var _locationDataMap = ds_map_find_value_ext(global.locationsRoomsDataMap, arg0, -1);
    
    if (_locationDataMap == -1 && arg1)
    {
        _locationDataMap = __dsDebuggerMapCreate();
        ds_map_add_map(global.locationsRoomsDataMap, arg0, _locationDataMap);
    }
    
    return _locationDataMap;
}
