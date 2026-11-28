function scr_locationRoomDelete(arg0, arg1)
{
    var _locationDataMap = scr_locationGet(arg0);
    
    if (_locationDataMap != -1)
    {
        var _roomDataMap = ds_map_find_value_ext(_locationDataMap, arg1, -1);
        
        if (_roomDataMap != -1)
        {
            _roomDataMap = __dsDebuggerMapDestroy(_roomDataMap);
            ds_map_delete(_locationDataMap, arg1);
        }
        
        if (ds_map_size(_locationDataMap) == 0)
            scr_locationDelete(arg0);
    }
}
