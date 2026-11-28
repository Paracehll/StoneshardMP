function scr_enemy_pyrophobia_mark()
{
    var _radius = 7;
    var _grid = -4;
    var _astar;
    
    with (o_controller)
    {
        _grid = global.__light_grid_fire;
        _astar = newgrid;
    }
    
    if (_grid == -4)
        exit;
    
    var _x1 = grid_x - _radius;
    var _y1 = grid_y - _radius;
    var _x2 = grid_x + _radius;
    var _y2 = grid_y + _radius;
    var _width = ds_grid_width(_grid);
    var _height = ds_grid_height(_grid);
    _x1 = clamp(_x1, 0, _width - 1);
    _y1 = clamp(_y1, 0, _height - 1);
    _x2 = clamp(_x2, 0, _width - 1);
    _y2 = clamp(_y2, 0, _height - 1);
    
    for (var i = _x1; i < _x2; i++)
    {
        for (var j = _y1; j < _y2; j++)
        {
            with (ds_grid_get(_grid, i, j))
            {
                var _x = x div 26;
                var _y = y div 26;
                
                if (astar_get_weight(_astar, i, j) == 2)
                {
                    if (max(abs(i - _x), abs(j - _y)) <= 2)
                        scr_collision_add(_astar, i, j, 19, false);
                }
            }
        }
    }
}
