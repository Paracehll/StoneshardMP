function scr_enemy_unit_fill_around(arg0, arg1, arg2 = 1, arg3 = true)
{
    var _astar_grid = o_controller.newgrid;
    var _clean_grid = o_controller.cleangrid;
    var _weight_grid = _astar_grid.grid;
    var _weight_grid_clean = _clean_grid.grid;
    var _temp_grid = _astar_grid.temp_grid;
    var _temp_grid_clean = _clean_grid.temp_grid;
    var _width = _astar_grid.width;
    var _height = _astar_grid.height;
    var _center_x = arg0.grid_x;
    var _center_y = arg0.grid_y;
    var _x1 = _center_x - arg2;
    var _y1 = _center_y - arg2;
    var _x2 = _center_x + arg2;
    var _y2 = _center_y + arg2;
    _x1 = clamp(_x1, 0, _width - 1);
    _y1 = clamp(_y1, 0, _height - 1);
    _x2 = clamp(_x2, 0, _width - 1);
    _y2 = clamp(_y2, 0, _height - 1);
    
    for (var i = _x1; i <= _x2; i++)
    {
        for (var j = _y1; j <= _y2; j++)
        {
            if (!arg3)
            {
                if (i == _center_x && j == _center_y)
                    continue;
            }
            
            if (ds_grid_get(_temp_grid, i, j) == -4)
            {
                ds_grid_set(_temp_grid, i, j, ds_grid_get(_weight_grid, i, j));
                ds_grid_set(_temp_grid_clean, i, j, ds_grid_get(_weight_grid_clean, i, j));
                var _cell_weight = astar_get_weight(_astar_grid, i, j);
                
                if (_cell_weight != 1000000)
                    scr_collision_add(_astar_grid, i, j, arg1, false);
            }
        }
    }
}
