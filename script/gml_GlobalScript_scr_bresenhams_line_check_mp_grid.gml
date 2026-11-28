function scr_bresenhams_line_check_mp_grid(arg0, arg1, arg2, arg3, arg4)
{
    var _grid = arg4;
    var _list = scr_bresenhams_line_get_list(arg0, arg1, arg2, arg3);
    var i = 0;
    var _c = ds_list_size(_list);
    
    while (i < _c)
    {
        var _x = ds_list_find_value(_list, i) * 26;
        var _y = ds_list_find_value(_list, i + 1) * 26;
        
        if (mp_grid_get_cell(_grid, _x, _y) == -1)
        {
            _list = __dsDebuggerListDestroy(_list);
            return true;
        }
        
        i += 2;
    }
    
    _list = __dsDebuggerListDestroy(_list);
    return false;
}
