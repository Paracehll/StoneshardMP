function astar_clear_cell(arg0, arg1, arg2)
{
    arg1 = math_floor(arg1);
    arg2 = math_floor(arg2);
    
    if (arg1 < 0 || arg2 < 0 || arg1 >= arg0.width || arg2 >= arg0.height)
        exit;
    
    var _new_value = arg0.default_value;
    
    if (ds_grid_get(arg0.weight_grid, arg1, arg2) > 0)
        _new_value = ds_grid_get(arg0.weight_grid, arg1, arg2);
    
    ds_grid_set(arg0.grid, arg1, arg2, _new_value);
    var _offset = ((floor(arg2) * arg0.width) + floor(arg1)) * 4;
    
    if (_offset < arg0.buff_grid_size)
        buffer_poke(arg0.buff_grid, _offset, buffer_u32, _new_value);
}
