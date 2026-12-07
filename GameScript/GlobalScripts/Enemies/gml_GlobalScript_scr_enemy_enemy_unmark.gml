function scr_enemy_enemy_unmark()
{
    var _newgrid = o_controller.newgrid;
    var _grid = o_controller.posgrid;
    var _width = ds_grid_width(_grid);
    var _height = ds_grid_height(_grid);
    
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            if (i == 0 && j == 0)
                continue;
            
            var _x = grid_x + i;
            var _y = grid_y + j;
            
            if (_x < 0 || _y < 0 || _x >= _width || _y >= _height)
                continue;
            
            with (ds_grid_get(_grid, _x, _y))
            {
                if (object_is(object_index, 3804))
                {
                    if (!is_dummy_ancestor && !object_is(object_index, 3480) && !is_poly_cell)
                    {
                        if (astar_before_avoid)
                        {
                            scr_collision_add_enemy(_newgrid, grid_x, grid_y, 1000000, false);
                            astar_before_avoid = false;
                        }
                    }
                }
            }
        }
    }
}
