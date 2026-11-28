function scr_locationRoomEntitySightsSaveDataGet(arg0)
{
    var _sightDataMap = __dsDebuggerMapCreate();
    
    with (arg0)
    {
        if (roomEntityType != "static")
        {
            ds_map_add(_sightDataMap, "x", x);
            ds_map_add(_sightDataMap, "y", y);
            ds_map_add(_sightDataMap, "object_name", object_get_name(object_index));
        }
    }
    
    return _sightDataMap;
}
