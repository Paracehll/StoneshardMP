function scr_locationRoomEntityInsectsSaveDataGet(arg0)
{
    var _insectDataMap = __dsDebuggerMapCreate();
    
    with (arg0)
    {
        if (roomEntityType != "static")
        {
            ds_map_add(_insectDataMap, "x", x);
            ds_map_add(_insectDataMap, "y", y);
            ds_map_add(_insectDataMap, "object_name", object_get_name(object_index));
        }
    }
    
    return _insectDataMap;
}
