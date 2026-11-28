function astar_add_cell(arg0, arg1, arg2, arg3 = 1000000, arg4 = true)
{
    arg1 = floor(arg1);
    arg2 = floor(arg2);
    
    if (arg3 < 0)
        arg3 = 2;
    
    if (arg1 < 0 || arg2 < 0 || arg1 >= arg0.width || arg2 >= arg0.height)
        exit;
    
    ds_grid_set(arg0.grid, arg1, arg2, arg3);
    
    if (arg3 != 1000000 && arg4)
        ds_grid_set(arg0.weight_grid, arg1, arg2, arg3);
    
    var _offset = ((arg2 * arg0.width) + arg1) * 4;
    
    if (_offset < arg0.buff_grid_size)
        buffer_poke(arg0.buff_grid, _offset, buffer_u32, arg3);
}

function astar_fast_add_cell(arg0, arg1, arg2, arg3 = 1000000, arg4 = true)
{
    arg1 = floor(arg1);
    arg2 = floor(arg2);
    ds_grid_set(arg0.grid, arg1, arg2, arg3);
    
    if (arg3 != 1000000 && arg4)
        ds_grid_set(arg0.weight_grid, arg1, arg2, arg3);
    
    var _offset = ((arg2 * arg0.width) + arg1) * 4;
    
    if (_offset < arg0.buff_grid_size)
        buffer_poke(arg0.buff_grid, _offset, buffer_u32, arg3);
}
