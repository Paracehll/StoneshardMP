function scr_fog_player_corner_validate()
{
    with (o_player)
    {
        if (global.__fog_player_corner_y != grid_y)
            global.__fog_player_corner_y = grid_y;
        
        var _center_x = grid_x;
        var _center_y = grid_y;
        var _range = math_round(VSN);
        var _x1 = _center_x - _range;
        var _x2 = _center_x + _range;
        var _y1 = _center_y - 1;
        var _y2 = _center_y + 2;
        var _losgrid = o_controller.wallgrid;
        _x1 = clamp(_x1, 0, ds_grid_width(_losgrid) - 1);
        _x2 = clamp(_x2, 0, ds_grid_height(_losgrid) - 1);
        
        for (var j = _y1; j < _y2; j++)
        {
            for (var i = _x1; i < _x2; i++)
            {
                with (instance_position((i * 26) + 13, (j * 26) + 13, c_wall_bottom))
                {
                    var _allow = true;
                    
                    with (ds_grid_get_ext(o_controller.posgrid, i, j + 1, -4))
                    {
                        if (object_is_ancestor(object_index, o_door_parent))
                            _allow = false;
                    }
                    
                    if (_allow)
                    {
                        with (ds_grid_get_ext(o_controller.posgrid, i + 1, j, -4))
                        {
                            if (object_is_ancestor(object_index, o_door_parent))
                                _allow = false;
                        }
                    }
                    
                    if (_allow)
                    {
                        with (ds_grid_get_ext(o_controller.posgrid, i - 1, j, -4))
                        {
                            if (object_is_ancestor(object_index, o_door_parent))
                                _allow = false;
                        }
                    }
                    
                    if (_allow && (image_index == 1 || image_index == 2 || image_index == 9 || image_index == 10))
                    {
                        if (j >= _center_y)
                            wallgrid_add(i, j, 5);
                        else
                            wallgrid_remove(i, j, 5);
                    }
                }
            }
        }
    }
}

global.__fog_player_corner_prev = [];
global.__fog_player_corner_y = 0;
