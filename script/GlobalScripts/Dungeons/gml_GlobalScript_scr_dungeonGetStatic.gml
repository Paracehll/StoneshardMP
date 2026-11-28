function scr_dungeonGetStatic(arg0)
{
    var _visitedNode = __dsDebuggerMapCreate();
    var _stack = ds_stack_create();
    var _directions = [["north", new Vector2(0, -1)], ["west", new Vector2(-1, 0)], ["east", new Vector2(1, 0)], ["south", new Vector2(0, 1)]];
    var _nodeName = ds_map_find_first(arg0);
    ds_map_add(_visitedNode, _nodeName, true);
    ds_stack_push(_stack, _nodeName);
    
    while (!ds_stack_empty(_stack))
    {
        var _currentNodeId = ds_stack_top(_stack);
        var _currentNode = ds_map_find_value(arg0, _currentNodeId);
        var _found = false;
        var role = ds_map_find_value(_currentNode, "role");
        
        for (var i = 0; i < 4; i++)
        {
            var _direction = _directions[i][0];
            var _neighbor = ds_map_find_value(_currentNode, _direction);
            
            if (!__is_undefined(_neighbor) && !ds_map_exists(_visitedNode, _neighbor))
            {
                ds_stack_push(_stack, _neighbor);
                ds_map_set(_visitedNode, _neighbor, true);
                _found = true;
                break;
            }
        }
        
        if (!_found)
        {
            if (ds_map_exists(staticMap, role))
                ds_map_set_post(staticMap, role, ds_map_find_value(staticMap, role) + 1);
            else
                ds_map_set(staticMap, role, 1);
            
            ds_stack_pop(_stack);
        }
    }
    
    _visitedNode = __dsDebuggerMapDestroy(_visitedNode);
    ds_stack_clear(_stack);
    ds_stack_destroy(_stack);
    _stack = -1;
}
