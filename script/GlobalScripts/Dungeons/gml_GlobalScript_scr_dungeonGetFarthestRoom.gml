function scr_dungeonGetFarthestRoom(arg0)
{
    var _newDistance = 0;
    var _distance = 0;
    var _farthestRoomKey = "1";
    var _size = ds_map_size(arg0);
    var _key = ds_map_find_first(arg0);
    var _enterNode = ds_map_find_value(arg0, "0");
    var _enterStruct = ds_map_find_value(_enterNode, "struct");
    
    for (var i = 0; i < _size; i++)
    {
        var _node = ds_map_find_value(arg0, _key);
        var _startNode = ds_map_find_value(_node, "name");
        var _roomStruct = ds_map_find_value(_node, "struct");
        
        if (ds_map_find_value(_node, "name") != "0" && ds_map_find_value(_node, "role") != "Boss")
        {
            _distance = point_distance(_enterStruct.X, _enterStruct.Y, _roomStruct.X, _roomStruct.Y);
            
            if (_distance > _newDistance)
            {
                _newDistance = _distance;
                _farthestRoomKey = _startNode;
            }
        }
        
        _key = ds_map_find_next(arg0, _key);
    }
    
    return string(_farthestRoomKey);
}
