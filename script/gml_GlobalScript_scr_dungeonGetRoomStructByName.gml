function scr_dungeonGetRoomStructByName(arg0)
{
    var _arrayRooms = array_create(0);
    var _size = ds_map_size(global.uniqueElement);
    var _key = ds_map_find_first(global.uniqueElement);
    
    for (var i = 0; i < _size; i++)
    {
        var _roomsArray = ds_map_find_value(global.uniqueElement, _key);
        var _roomArraySize = array_length(_roomsArray);
        
        for (var j = 0; j < _roomArraySize; j++)
            array_push(_arrayRooms, _roomsArray[j][0]);
        
        _key = ds_map_find_next(global.uniqueElement, _key);
    }
    
    _size = array_length(_arrayRooms);
    
    for (var i = 0; i < _size; i++)
    {
        var _room = _arrayRooms[i];
        
        if (_room.Name == arg0)
            return _room.Clone();
    }
    
    return -4;
}
