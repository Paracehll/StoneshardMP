function scr_dungeonGetRoomArray(arg0, arg1)
{
    var _size = array_length(arg0);
    var _roomsArray = array_create(0);
    
    for (var _roomCount = 0; _roomCount < _size; _roomCount++)
    {
        var _parsingRoom = array_get_safe(arg0, _roomCount);
        var _roomName = room_get_name(_parsingRoom);
        var _roomMap = ds_map_find_value(global.presets_map_dungeon, _roomName);
        var _roomSettings = ds_map_find_value(_roomMap, "roomSettings");
        var _roomWidth = ds_map_find_value(_roomSettings, "Width");
        var _roomHeight = ds_map_find_value(_roomSettings, "Height");
        var _width = _roomWidth div 26;
        var _height = _roomHeight div 26;
        var _tilesInfo = ds_map_find_value(global.dungeonRoomMap, _roomName);
        var _currentRoom = new ctr_roomStruct(_roomName, _tilesInfo[0], _width, _height, 0, 0, arg1, _tilesInfo[1]);
        array_push(_roomsArray, _currentRoom);
    }
    
    return _roomsArray;
}
