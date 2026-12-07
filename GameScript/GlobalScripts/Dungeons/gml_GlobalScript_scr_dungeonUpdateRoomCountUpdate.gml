function scr_dungeonUpdateRoomCountUpdate(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _localRoomsMap = scr_dungeonGetRoomsDropCurrentMap(arg0, arg1);
    var _roomCountMap = scr_dungeonGetRoomsDropMap(arg0, arg1);
    
    if (ds_map_size(_localRoomsMap) == 0)
        exit;
    
    var _localRoomsMapSize = ds_map_size(_localRoomsMap);
    var _roleKey = ds_map_find_first(_localRoomsMap);
    
    for (var i = 0; i < _localRoomsMapSize; i++)
    {
        var _roomCounter = ds_map_find_value(_localRoomsMap, _roleKey);
        var _roomCounterSize = ds_map_size(_roomCounter);
        var _roomKey = ds_map_find_first(_roomCounter);
        
        for (var j = 0; j < _roomCounterSize; j++)
        {
            ds_map_set(ds_map_find_value(_roomCountMap, _roleKey), _roomKey, ds_map_find_value(ds_map_find_value(_roomCountMap, _roleKey), _roomKey) + ds_map_find_value(ds_map_find_value(_localRoomsMap, _roleKey), _roomKey));
            _roomKey = ds_map_find_next(_roomCounter, _roomKey);
        }
        
        _roleKey = ds_map_find_next(_localRoomsMap, _roleKey);
    }
    
    __dsDebuggerMapClear(_localRoomsMap);
}
