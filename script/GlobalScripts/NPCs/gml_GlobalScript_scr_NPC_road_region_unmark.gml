function scr_NPC_road_region_unmark()
{
    var _radius = 6;
    var _x1 = grid_x - _radius;
    var _y1 = grid_y - _radius;
    var _x2 = grid_x + _radius;
    var _y2 = grid_y + _radius;
    var _grid = -4;
    var _astar;
    
    with (o_controller)
    {
        _grid = NPC_road_grid;
        _astar = newgrid;
    }
    
    if (_grid == -4)
        exit;
    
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
                if (astar_get_weight(_astar, i, j) == 1)
                    scr_collision_add(_astar, i, j, 2, false);
            }
        }
    }
}
