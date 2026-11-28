function scr_point_visibility(arg0, arg1, arg2, arg3, arg4 = false)
{
    var _los_flags = 4;
    var _width = 0;
    var _height = 0;
    var _grid = -4;
    
    with (o_controller)
    {
        _grid = wallgrid;
        _width = ds_grid_width(_grid);
        _height = ds_grid_height(_grid);
    }
    
    if (_grid == -4)
        return false;
    
    if (!arg4)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
        arg2 = arg2 div 26;
        arg3 = arg3 div 26;
    }
    
    if (arg0 < 0 || arg1 < 0 || arg0 >= _width || arg1 >= _height)
        return false;
    
    if (arg2 < 0 || arg3 < 0 || arg2 >= _width || arg3 >= _height)
        return false;
    
    var _resul = !scr_raycast_mod(arg0, arg1, arg2, arg3, raycast_callback_LOS, _los_flags, false);
    return _resul;
}
