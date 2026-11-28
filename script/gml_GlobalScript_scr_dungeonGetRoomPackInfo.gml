function scr_dungeonGetRoomPackInfo(arg0)
{
    var _rolesArraySize = array_length(arg0);
    var _dropMap = __dsDebuggerMapCreate();
    
    for (var _roleCount = 0; _roleCount < _rolesArraySize; _roleCount++)
    {
        var _rooms = arg0[_roleCount].Rooms;
        var _role = arg0[_roleCount].Role;
        var _roomsArraySize = array_length(_rooms);
        var _dropRooms = -1;
        
        if (ds_map_exists(_dropMap, _role))
        {
            __show_debug_message("[DUNGEON CONTROLLER - scr_dungeonGetRoomPackInfo] " + string(_role) + " role is in map already!");
            continue;
        }
        else
        {
            _dropRooms = __dsDebuggerMapCreate();
            ds_map_add_map(_dropMap, _role, _dropRooms);
        }
        
        for (var _roomCount = 0; _roomCount < _roomsArraySize; _roomCount++)
        {
            var _key = room_get_name(_rooms[_roomCount]);
            
            if (__is_undefined(ds_map_find_value(global.dungeonRoomMap, _key)))
            {
                var _roomMap = ds_map_find_value(global.presets_map_dungeon, _key);
                var _roomName = ds_map_find_value(_roomMap, "name");
                var _roomSettings = ds_map_find_value(_roomMap, "roomSettings");
                var _roomWidth = ds_map_find_value(_roomSettings, "Width");
                var _roomHeight = ds_map_find_value(_roomSettings, "Height");
                var _width = _roomWidth div 26;
                var _height = _roomHeight div 26;
                var _tilesInfo = scr_dungeonStartParsingRoom(_roomName, _width, _height);
                ds_map_add(global.dungeonRoomMap, _key, _tilesInfo);
            }
            
            ds_map_add(_dropRooms, _key, 0);
        }
    }
    
    if (!o_dungeon_controller.isCustomLoad)
    {
        var _roomsDropNumber = scr_dungeonGetRoomsDropMap();
        var _dropMapKeysArray = ds_map_keys_to_array(_dropMap);
        var _dropMapKeysArrayLength = array_length(_dropMapKeysArray);
        
        for (var i = 0; i < _dropMapKeysArrayLength; i++)
        {
            var _dropMapKey = _dropMapKeysArray[i];
            var _roomsMap = ds_map_find_value_ext(_dropMap, _dropMapKey, -4);
            var _roleMap = ds_map_find_value_ext(_roomsDropNumber, _dropMapKey, -4);
            
            if (_roleMap == -4)
            {
                _roleMap = __dsDebuggerMapCreate();
                ds_map_add_map(_roomsDropNumber, _dropMapKey, _roleMap);
            }
            
            var _roomsMapKeysArray = ds_map_keys_to_array(_roomsMap);
            var _roomsMapKeysArrayLength = array_length(_roomsMapKeysArray);
            
            for (var j = 0; j < _roomsMapKeysArrayLength; j++)
            {
                var _roomMapKey = _roomsMapKeysArray[j];
                
                if (!ds_map_exists(_roleMap, _roomMapKey))
                    ds_map_add(_roleMap, _roomMapKey, 0);
            }
        }
    }
    
    _dropMap = __dsDebuggerMapDestroy(_dropMap);
}
