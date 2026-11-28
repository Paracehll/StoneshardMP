function scr_dungeonConnectMainRooms(arg0 = -4)
{
    var _visitedNode = __dsDebuggerMapCreate();
    var _stack = ds_stack_create();
    var _directions = ["north", "west", "east", "south"];
    ds_stack_push(_stack, "0");
    var _startNode = ds_map_find_value(floorGraph, "0");
    var _nodeRoom = ds_map_find_value(_startNode, "struct");
    var role = ds_map_find_value(_startNode, "role");
    var _struct = scr_dungeonGetLesslesRoomStructByRole(role);
    _struct.X = 200;
    _struct.Y = 200;
    ds_map_set(_startNode, "struct", _struct);
    ds_map_add(_visitedNode, "0", true);
    
    while (!ds_stack_empty(_stack))
    {
        var _currentNode = ds_stack_top(_stack);
        var _neighbors = ds_map_find_value(floorGraph, _currentNode);
        var _found = false;
        
        for (var i = 0; i < 4; i++)
        {
            var _direction = _directions[i];
            var _neighbor = ds_map_find_value(_neighbors, _direction);
            
            if (!__is_undefined(_neighbor) && !ds_map_exists(_visitedNode, _neighbor))
            {
                ds_stack_push(_stack, _neighbor);
                
                if (!scr_dungeonWeldingTwoRooms(_neighbors, _direction, ds_map_find_value(floorGraph, _neighbor)))
                {
                    __show_debug_message(ds_map_find_value(_neighbors, "name") + " can't connectet to " + ds_map_find_value(ds_map_find_value(floorGraph, _neighbor), "name"));
                    __show_debug_message("direction " + _direction);
                    ds_stack_clear(_stack);
                    _visitedNode = __dsDebuggerMapDestroy(_visitedNode);
                    return false;
                }
                
                ds_map_add(_visitedNode, _neighbor, true);
                _found = true;
                break;
            }
        }
        
        if (!_found)
            ds_stack_pop(_stack);
    }
    
    _visitedNode = __dsDebuggerMapDestroy(_visitedNode);
    ds_stack_clear(_stack);
    _stack = ds_stack_destroy(_stack);
    return true;
}
