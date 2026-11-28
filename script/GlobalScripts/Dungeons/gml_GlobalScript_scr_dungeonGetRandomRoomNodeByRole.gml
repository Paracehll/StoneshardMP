function scr_dungeonGetRandomRoomNodeByRole(arg0, arg1, arg2 = "None", arg3 = -4)
{
    var _size = ds_map_size(arg0);
    var _key = ds_map_find_first(arg0);
    var _roomList = __dsDebuggerListCreate();
    
    for (var i = 0; i < _size; i++)
    {
        var _node = ds_map_find_value(arg0, _key);
        
        if (ds_map_find_value(_node, "role") == arg1)
            ds_list_add(_roomList, _node);
        
        _key = ds_map_find_next(arg0, _key);
    }
    
    var _randomRoom = undefined;
    
    if (arg2 == "None")
    {
        _randomRoom = ds_list_find_value(_roomList, irandom(ds_list_size(_roomList) - 1));
    }
    else
    {
        var _potencialRoomList = __dsDebuggerListCreate();
        var _direction = ["north", "west", "east", "south"];
        var _roomListSize = ds_list_size(_roomList);
        
        for (var i = 0; i < _roomListSize; i++)
        {
            var _isValidNode = true;
            var _potentialNode = ds_list_find_value(_roomList, i);
            
            for (var k = 0; k < UnknownEnum.Value_4; k++)
            {
                var _currentDirection = _direction[k];
                var _neighboringNodeName = ds_map_find_value(_potentialNode, _currentDirection);
                
                if (arg3 != -4 && (!__is_undefined(_neighboringNodeName) && arg3 == _currentDirection))
                {
                    _isValidNode = false;
                    break;
                }
                
                if (!__is_undefined(_neighboringNodeName))
                {
                    var _neighboringNode = ds_map_find_value(floorGraph, _neighboringNodeName);
                    
                    if (!__is_undefined(_neighboringNode) && ds_map_find_value(_neighboringNode, "role") == arg2)
                    {
                        _isValidNode = false;
                        break;
                    }
                }
            }
            
            if (_isValidNode)
                ds_list_add(_potencialRoomList, _potentialNode);
        }
        
        _randomRoom = ds_list_find_value(_potencialRoomList, irandom(ds_list_size(_potencialRoomList) - 1));
        _potencialRoomList = __dsDebuggerListDestroy(_potencialRoomList);
    }
    
    _roomList = __dsDebuggerListDestroy(_roomList);
    return _randomRoom;
}

enum UnknownEnum
{
    Value_4 = 4
}
