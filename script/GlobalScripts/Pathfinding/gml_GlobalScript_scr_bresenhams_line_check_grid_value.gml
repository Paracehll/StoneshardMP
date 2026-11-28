function scr_bresenhams_line_check_grid_value(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var _grid = arg4;
    var _value = arg5;
    var _list = scr_bresenhams_line_get_list(arg0, arg1, arg2, arg3);
    
    for (var i = 0; i < ds_list_size(_list); i += 2)
    {
        var _x = ds_list_find_value(_list, i) * 26;
        var _y = ds_list_find_value(_list, i + 1) * 26;
        
        if (ds_grid_get(_grid, _x, _y) == _value)
        {
            _list = __dsDebuggerListDestroy(_list);
            return true;
        }
    }
    
    _list = __dsDebuggerListDestroy(_list);
    return false;
}
