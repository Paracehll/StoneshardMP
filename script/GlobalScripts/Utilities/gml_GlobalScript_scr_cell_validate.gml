function scr_cell_validate(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = false)
{
    if (arg4 == -4)
        return false;
    
    var _next_x = arg0 + arg2;
    var _next_y = arg1 + arg3;
    
    if (_next_x < 0 || _next_x >= ds_grid_width(arg4) || _next_y < 0 || _next_y >= ds_grid_height(arg4) || arg0 < 0 || arg0 >= ds_grid_width(arg4) || arg1 < 0 || arg1 >= ds_grid_height(arg4))
        return false;
    
    var _is_diag = (abs(arg2) + abs(arg3)) > 1;
    
    if (_is_diag)
    {
        var _point_A = ds_grid_get_ext(arg4, arg0, _next_y, 0);
        var _point_B = ds_grid_get_ext(arg4, _next_x, arg1, 0);
        var _validate;
        
        if (arg6)
            _validate = arg5(_point_A) || arg5(_point_B);
        else
            _validate = arg5(_point_A) && arg5(_point_B);
        
        if (_validate)
            return true;
        
        return false;
    }
    
    return true;
}

function scr_cell_astar_validate(arg0)
{
    return arg0 != 1000000;
}

function scr_cell_posgrid_validate(arg0)
{
    if (instance_exists(arg0))
        return !object_is_ancestor(arg0.object_index, o_unit);
    
    return true;
}
