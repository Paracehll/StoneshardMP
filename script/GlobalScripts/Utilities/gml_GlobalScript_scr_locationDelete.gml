function scr_locationDelete(arg0)
{
    var _locationDataMap = scr_locationGet(arg0);
    
    if (_locationDataMap != -1)
    {
        _locationDataMap = __dsDebuggerMapDestroy(_locationDataMap);
        ds_map_delete(global.locationsRoomsDataMap, arg0);
    }
}
