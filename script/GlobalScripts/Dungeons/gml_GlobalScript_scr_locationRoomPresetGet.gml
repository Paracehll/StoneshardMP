function scr_locationRoomPresetGet(arg0, arg1, arg2, arg3 = false)
{
    var _roomDataMap = scr_locationRoomGet(arg0, arg1, arg3);
    var _presetDataMap = -1;
    
    if (_roomDataMap != -1)
    {
        _presetDataMap = ds_map_find_value_ext(_roomDataMap, arg2, -1);
        
        if (_presetDataMap == -1 && arg3)
        {
            _presetDataMap = __dsDebuggerMapCreate();
            ds_map_add(_presetDataMap, "flags", 0);
            ds_map_add(_presetDataMap, "entitiesDataMapString", "N/A");
            ds_map_add_map(_roomDataMap, arg2, _presetDataMap);
        }
    }
    
    return _presetDataMap;
}
