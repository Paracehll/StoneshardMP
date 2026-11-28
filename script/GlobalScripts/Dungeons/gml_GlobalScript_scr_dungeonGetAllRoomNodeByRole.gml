function scr_dungeonGetAllRoomNodeByRole(arg0, arg1, arg2 = "None", arg3 = -4)
{
    var _size = ds_map_size(arg0);
    var _key = ds_map_find_first(arg0);
    var _roomsArray = array_create(0);
    
    for (var i = 0; i < _size; i++)
    {
        var _node = ds_map_find_value(arg0, _key);
        
        if (ds_map_find_value(_node, "role") == arg1)
            array_push(_roomsArray, _node);
        
        _key = ds_map_find_next(arg0, _key);
    }
    
    return _roomsArray;
}
