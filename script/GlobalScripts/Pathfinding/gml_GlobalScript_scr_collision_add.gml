function scr_collision_add(arg0, arg1, arg2, arg3 = 1000000, arg4 = true, arg5 = -1, arg6 = -1)
{
    arg1 = floor(arg1);
    arg2 = floor(arg2);
    
    if (arg1 < 0 || arg2 < 0 || arg1 >= arg0.width || arg2 >= arg0.height)
        return 0;
    
    if (arg3 < 0)
        arg3 = 2;
    
    if (arg6 != -1)
        astar_type_set(global.astar_type_grid, arg1, arg2, arg6);
    
    ds_grid_set(arg0.grid, arg1, arg2, arg3);
    
    if (arg3 != 1000000 && arg4)
        ds_grid_set(arg0.weight_grid, arg1, arg2, arg3);
    
    var _offset = ((arg2 * arg0.width) + arg1) * 4;
    
    if (_offset < arg0.buff_grid_size)
        buffer_poke(arg0.buff_grid, _offset, buffer_u32, arg3);
    
    if (arg5 != -4)
    {
        with (o_controller)
        {
            var _cleangrid = cleangrid;
            var _clean_value_final = arg3;
            
            if (arg5 != -1)
                _clean_value_final = arg5;
            
            ds_grid_set(_cleangrid.grid, arg1, arg2, _clean_value_final);
            
            if (_clean_value_final != 1000000 && arg4)
                ds_grid_set(_cleangrid.weight_grid, arg1, arg2, _clean_value_final);
            
            _offset = ((arg2 * _cleangrid.width) + arg1) * 4;
            
            if (_offset < _cleangrid.buff_grid_size)
                buffer_poke(_cleangrid.buff_grid, _offset, buffer_u32, _clean_value_final);
        }
    }
}

function scr_collision_add_enemy(arg0, arg1, arg2, arg3 = 1000000, arg4 = false)
{
    var _clean_value = 18;
    var _astar_type = -1;
    arg1 = floor(arg1);
    arg2 = floor(arg2);
    
    if (arg1 < 0 || arg2 < 0 || arg1 >= arg0.width || arg2 >= arg0.height)
        return 0;
    
    if (arg3 < 0)
        arg3 = 2;
    
    if (_astar_type != -1)
        astar_type_set(global.astar_type_grid, arg1, arg2, _astar_type);
    
    ds_grid_set(arg0.grid, arg1, arg2, arg3);
    
    if (arg3 != 1000000 && arg4)
        ds_grid_set(arg0.weight_grid, arg1, arg2, arg3);
    
    var _offset = ((arg2 * arg0.width) + arg1) * 4;
    
    if (_offset < arg0.buff_grid_size)
        buffer_poke(arg0.buff_grid, _offset, buffer_u32, arg3);
    
    if (_clean_value != -4)
    {
        with (o_controller)
        {
            var _cleangrid = cleangrid;
            var _clean_value_final = arg3;
            
            if (_clean_value != -1)
                _clean_value_final = _clean_value;
            
            ds_grid_set(_cleangrid.grid, arg1, arg2, _clean_value_final);
            
            if (_clean_value_final != 1000000 && arg4)
                ds_grid_set(_cleangrid.weight_grid, arg1, arg2, _clean_value_final);
            
            _offset = ((arg2 * _cleangrid.width) + arg1) * 4;
            
            if (_offset < _cleangrid.buff_grid_size)
                buffer_poke(_cleangrid.buff_grid, _offset, buffer_u32, _clean_value_final);
        }
    }
}

function scr_collision_add_stuff(arg0, arg1, arg2, arg3 = 1000000, arg4 = false)
{
    var _clean_value = 1000000;
    var _astar_type = 1;
    arg1 = floor(arg1);
    arg2 = floor(arg2);
    
    if (arg1 < 0 || arg2 < 0 || arg1 >= arg0.width || arg2 >= arg0.height)
        return 0;
    
    if (arg3 < 0)
        arg3 = 2;
    
    if (_astar_type != -1)
        astar_type_set(global.astar_type_grid, arg1, arg2, _astar_type);
    
    ds_grid_set(arg0.grid, arg1, arg2, arg3);
    
    if (arg3 != 1000000 && arg4)
        ds_grid_set(arg0.weight_grid, arg1, arg2, arg3);
    
    var _offset = ((arg2 * arg0.width) + arg1) * 4;
    
    if (_offset < arg0.buff_grid_size)
        buffer_poke(arg0.buff_grid, _offset, buffer_u32, arg3);
    
    if (_clean_value != -4)
    {
        with (o_controller)
        {
            var _cleangrid = cleangrid;
            var _clean_value_final = arg3;
            
            if (_clean_value != -1)
                _clean_value_final = _clean_value;
            
            ds_grid_set(_cleangrid.grid, arg1, arg2, _clean_value_final);
            
            if (_clean_value_final != 1000000 && arg4)
                ds_grid_set(_cleangrid.weight_grid, arg1, arg2, _clean_value_final);
            
            _offset = ((arg2 * _cleangrid.width) + arg1) * 4;
            
            if (_offset < _cleangrid.buff_grid_size)
                buffer_poke(_cleangrid.buff_grid, _offset, buffer_u32, _clean_value_final);
        }
    }
}

function scr_is_can_broke(arg0 = id)
{
    if (!instance_exists(arg0))
        return false;
    
    if (variable_instance_exists(arg0, "can_broke"))
        return arg0.can_broke;
    
    return false;
}
