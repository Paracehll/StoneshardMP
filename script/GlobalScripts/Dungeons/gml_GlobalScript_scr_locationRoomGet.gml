function scr_locationRoomGet(arg0, arg1, arg2 = false)
{
    var _locationDataMap = scr_locationGet(arg0, arg2);
    var _roomDataMap = -1;
    
    if (_locationDataMap != -1)
    {
        _roomDataMap = ds_map_find_value_ext(_locationDataMap, arg1, -1);
        
        if (_roomDataMap == -1 && arg2)
        {
            _roomDataMap = __dsDebuggerMapCreate();
            ds_map_add_map(_locationDataMap, arg1, _roomDataMap);
        }
    }
    
    return _roomDataMap;
}
