function scr_locationRoomEntityNpcSaveDataGet(arg0)
{
    var _npcDataMap = __dsDebuggerMapCreate();
    
    with (arg0)
    {
        ds_map_add(_npcDataMap, "x", x);
        ds_map_add(_npcDataMap, "y", y);
        ds_map_add(_npcDataMap, "object_name", object_get_name(object_index));
        ds_map_add_map(_npcDataMap, "dataMap", saveSelfData());
    }
    
    return _npcDataMap;
}
