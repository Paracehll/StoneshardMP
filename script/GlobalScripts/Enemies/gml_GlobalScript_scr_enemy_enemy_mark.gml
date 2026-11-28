function scr_enemy_enemy_mark()
{
    var _is_melee = !is_shoot;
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
                    if (state == "flee")
                    {
                    }
                    else if (id == other.id)
                    {
                    }
                    else if (_is_melee && is_shoot)
                    {
                    }
                    else if (is_player())
                    {
                    }
                    else
                    {
                        if (!is_poly_cell)
                        {
                            if ((xx div 26) != _x || (yy div 26) != _y)
                                continue;
                        }
                        
                        if (!is_dummy_ancestor && !object_is(object_index, 3480) && !is_poly_cell)
                        {
                            astar_before_avoid = true;
                            scr_collision_add(_newgrid, grid_x, grid_y, 1000000, false);
                        }
                    }
                }
            }
        }
    }
}
