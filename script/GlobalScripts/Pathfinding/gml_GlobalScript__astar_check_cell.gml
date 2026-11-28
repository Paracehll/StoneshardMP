function _astar_check_cell(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11 = false)
{
    var _x = arg0 + arg2;
    var _y = arg1 + arg3;
    var new_cost = ds_grid_get(arg8, arg0, arg1) + ds_grid_get(arg9, _x, _y);
    
    if (ds_grid_get(arg8, _x, _y) == -4 || new_cost < ds_grid_get(arg8, _x, _y))
    {
        ds_grid_set(arg8, _x, _y, new_cost);
        var priority = new_cost + (abs(arg4 - _x) + abs(arg5 - _y));
        ds_priority_add(arg10, [_x, _y], priority);
        ds_grid_set(arg6, _x, _y, arg0);
        ds_grid_set(arg7, _x, _y, arg1);
    }
}
