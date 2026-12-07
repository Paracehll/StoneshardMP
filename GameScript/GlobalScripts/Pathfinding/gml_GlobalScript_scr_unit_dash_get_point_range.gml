function scr_unit_dash_get_point_range(arg0, arg1, arg2, arg3, arg4 = astar_grid_path_skill, arg5 = 1, arg6 = false)
{
    var _result = -4;
    var _path = scr_path_to_point(arg1, arg2, arg0, arg4);
    
    if (_path == -4)
    {
        return _result;
    }
    else if (arg6)
    {
        return _path;
    }
    else
    {
        var _len = path_get_number(_path);
        var _index = min(arg3, _len - arg5);
        var _x = path_get_point_x(_path, _index);
        var _y = path_get_point_y(_path, _index);
        path_delete(_path);
        _result = [_x, _y];
    }
    
    return _result;
}
