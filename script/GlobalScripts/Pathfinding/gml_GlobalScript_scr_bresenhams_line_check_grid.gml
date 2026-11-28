function scr_bresenhams_line_check_grid(arg0, arg1, arg2, arg3, arg4)
{
    var _grid = arg4;
    var _list = scr_bresenhams_line_get_list(arg0, arg1, arg2, arg3);
    var _size = ds_list_size(_list);
    
    for (var i = 0; i < _size; i += 2)
    {
        var _x = ds_list_find_value(_list, i) * 26;
        var _y = ds_list_find_value(_list, i + 1) * 26;
        
        if (ds_grid_get(_grid, _x, _y))
        {
            _list = __dsDebuggerListDestroy(_list);
            return true;
        }
    }
    
    _list = __dsDebuggerListDestroy(_list);
    return false;
}
