function scr_dungeonGetDrawGraphInfo(arg0)
{
    var _visitedNode = __dsDebuggerMapCreate();
    var _stack = ds_stack_create();
    var _directions = [["north", new Vector2(0, -1)], ["west", new Vector2(-1, 0)], ["east", new Vector2(1, 0)], ["south", new Vector2(0, 1)]];
    var coordsGrid = scr_dungeonCreateDrawGraphInfo(30);
    var coord = new Vector2(15, 15);
    var _nodeName = ds_map_find_first(arg0);
    ds_stack_push(_stack, [_nodeName, coord]);
    ds_grid_set(coordsGrid, coord.x, coord.y, new ctr_cell(true, _nodeName, coord.x, coord.y));
    __show_debug_message(_nodeName + ":" + string(coord));
    ds_map_add(_visitedNode, _nodeName, true);
    
    while (!ds_stack_empty(_stack))
    {
        var _stackArray = ds_stack_top(_stack);
        var _currentNode = _stackArray[0];
        var _mainCoord = _stackArray[1];
        var _neighbors = ds_map_find_value(arg0, _currentNode);
        var _found = false;
        
        for (var i = 0; i < 4; i++)
        {
            var _direction = _directions[i][0];
            var _neighbor = ds_map_find_value(_neighbors, _direction);
            
            if (!__is_undefined(_neighbor) && !ds_map_exists(_visitedNode, _neighbor))
            {
                var newCoord = new Vector2(_mainCoord.x + _directions[i][1].x, _mainCoord.y + _directions[i][1].y);
                ds_stack_push(_stack, [_neighbor, newCoord]);
                ds_grid_set(coordsGrid, newCoord.x, newCoord.y, new ctr_cell(true, _neighbor, newCoord.x, newCoord.y));
                ds_map_set(_visitedNode, _neighbor, true);
                _found = true;
                break;
            }
        }
        
        if (!_found)
            ds_stack_pop(_stack);
    }
    
    _visitedNode = __dsDebuggerMapDestroy(_visitedNode);
    ds_stack_clear(_stack);
    ds_stack_destroy(_stack);
    _stack = -1;
    var _maxY = 0;
    var _isFirst = false;
    var _width = ds_grid_width(coordsGrid);
    var _height = ds_grid_height(coordsGrid);
    var _minX, _minY, _maxX;
    
    for (var _x = 0; _x < _width; _x++)
    {
        for (var _y = 0; _y < _height; _y++)
        {
            var _room = ds_grid_get(coordsGrid, _x, _y);
            
            if (_room.Collision)
            {
                if (!_isFirst)
                {
                    _isFirst = true;
                    _minX = _x;
                    _minY = _y;
                    _maxX = _x;
                    _maxY = _y;
                }
                else
                {
                    _minX = (_x < _minX) ? _x : _minX;
                    _minY = (_y < _minY) ? _y : _minY;
                    _maxX = (_x > _maxX) ? _x : _maxX;
                    _maxY = (_y > _maxY) ? _y : _maxY;
                }
            }
        }
    }
    
    ds_grid_set_grid_region(coordsGrid, coordsGrid, _minX, _minY, _maxX, _maxY, 0, 0);
    ds_grid_resize(coordsGrid, (_maxX - _minX) + 1, (_maxY - _minY) + 1);
    return coordsGrid;
}
