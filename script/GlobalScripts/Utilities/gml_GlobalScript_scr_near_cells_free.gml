function scr_near_cells_free(arg0, arg1, arg2 = true, arg3 = true, arg4 = true)
{
    var _validate = false;
    
    with (o_controller)
    {
        for (var i = -1; i <= 1; i++)
        {
            for (var j = -1; j <= 1; j++)
            {
                if (i == 0 && j == 0)
                    continue;
                
                var _collision_validate = astar_get_cell(newgrid, arg0 + i, arg1 + j) != -1;
                var _pos_next_validate = true;
                var _grid_next_validate = true;
                
                if (arg2)
                {
                    _pos_next_validate = ds_grid_get_ext(posgrid, arg0 + i, arg1 + j, -4);
                    
                    if (arg3)
                    {
                        if (instance_exists(_pos_next_validate))
                            _pos_next_validate = !object_is_ancestor(_pos_next_validate.object_index, o_unit);
                        else
                            _pos_next_validate = true;
                    }
                    else
                    {
                        _pos_next_validate = !instance_exists(_pos_next_validate);
                    }
                }
                
                if (arg4)
                    _grid_next_validate = scr_grid_next_offset_validate(arg0, arg1, i, j, false);
                
                if (_collision_validate && _pos_next_validate && _grid_next_validate)
                {
                    _validate = true;
                    break;
                }
            }
        }
    }
    
    return _validate;
}
