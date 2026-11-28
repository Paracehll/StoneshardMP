function scr_target_near_cell_search(arg0 = -4, arg1 = -4)
{
    if (arg0 == -4)
        arg0 = target.grid_x;
    
    if (arg1 == -4)
        arg1 = target.grid_x;
    
    var _start_x = arg0;
    var _start_y = arg1;
    var _dist = 100000000;
    var _value = 1000000;
    var _width = o_controller.newgrid.width;
    var _height = o_controller.newgrid.height;
    
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            var _x = _start_x + i;
            var _y = _start_y + j;
            
            if (_x < 0 || _y < 0 || _x >= _width || _y >= _height)
                continue;
            
            var _v = ds_grid_get(o_controller.newgrid.grid, _x, _y);
            
            if (_v < _value)
            {
                var _d = abs(grid_x - _x) + abs(grid_y - _y);
                
                if (_d < _dist)
                {
                    _dist = _d;
                    _value = _v;
                    path_find_search_cell_x = _x;
                    path_find_search_cell_y = _y;
                }
            }
        }
    }
}
