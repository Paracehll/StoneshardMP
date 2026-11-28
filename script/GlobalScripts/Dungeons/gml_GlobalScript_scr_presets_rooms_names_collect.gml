function scr_presets_rooms_names_collect()
{
    var _roomsNamesMap = __dsDebuggerMapCreate();
    
    for (var _i = 0; room_exists(_i); _i++)
    {
        var _roomName = room_get_name(_i);
        var _roomNameLower = string_lower(_roomName);
        ds_map_add(_roomsNamesMap, _roomNameLower, _roomName);
    }
    
    return _roomsNamesMap;
}
