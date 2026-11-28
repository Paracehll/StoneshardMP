function scr_dungeonGetRoomsByRole(arg0, arg1)
{
    var _roomsArray = array_create(0);
    var _size = array_length(arg1);
    
    for (var i = 0; i < _size; i++)
    {
        var _graphSize = ds_map_size(arg0);
        var _key = ds_map_find_first(arg0);
        
        for (var k = 0; k < _graphSize; k++)
        {
            var _node = ds_map_find_value(arg0, _key);
            var _role = ds_map_find_value(_node, "role");
            
            if (_role == arg1[i])
                array_push(_roomsArray, _node);
            
            _key = ds_map_find_next(arg0, _key);
        }
    }
    
    return _roomsArray;
}
