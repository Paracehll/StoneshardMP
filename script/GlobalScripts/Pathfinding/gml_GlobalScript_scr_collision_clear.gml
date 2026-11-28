function scr_collision_clear(arg0, arg1, arg2, arg3 = true, arg4 = false)
{
    arg1 = floor(arg1);
    arg2 = floor(arg2);
    
    if (arg1 < 0 || arg2 < 0 || arg1 >= arg0.width || arg2 >= arg0.height)
        exit;
    
    if (arg4)
        astar_type_set(global.astar_type_grid, arg1, arg2, 1);
    
    var _new_value = arg0.default_value;
    
    if (ds_grid_get(arg0.weight_grid, arg1, arg2) > 0)
        _new_value = ds_grid_get(arg0.weight_grid, arg1, arg2);
    
    ds_grid_set(arg0.grid, arg1, arg2, _new_value);
    var _offset = ((floor(arg2) * arg0.width) + floor(arg1)) * 4;
    
    if (_offset < arg0.buff_grid_size)
        buffer_poke(arg0.buff_grid, _offset, buffer_u32, _new_value);
    
    if (arg3)
    {
        arg0 = o_controller.cleangrid;
        _new_value = arg0.default_value;
        
        if (ds_grid_get(arg0.weight_grid, arg1, arg2) > 0)
            _new_value = ds_grid_get(arg0.weight_grid, arg1, arg2);
        
        ds_grid_set(arg0.grid, arg1, arg2, _new_value);
        _offset = ((floor(arg2) * arg0.width) + floor(arg1)) * 4;
        
        if (_offset < arg0.buff_grid_size)
            buffer_poke(arg0.buff_grid, _offset, buffer_u32, _new_value);
    }
    
    if (global.poly_cell_exists)
    {
        if (global.poly_cell_collision_clear_enable)
        {
            if (ds_grid_get(arg0.grid, arg1, arg2) == 2)
            {
                var _array = global.poly_cell_array;
                var _count = array_length(_array);
                
                for (var i = 0; i < _count; i++)
                {
                    with (_array[i])
                    {
                        var _placelist_count = array_length(placelist);
                        
                        for (var j = 0; j < _placelist_count; j += 2)
                        {
                            var _cx = grid_x + placelist[j];
                            var _cy = grid_y + placelist[j + 1];
                            
                            if (_cx == arg1 && _cy == arg2)
                            {
                                scr_collision_add_enemy(arg0, arg1, arg2, poly_cell_weight);
                                break;
                            }
                        }
                    }
                }
            }
        }
    }
}
