function scr_path_bresenham_filter(arg0, arg1, arg2, arg3, arg4 = -4)
{
    if (scr_is_ground(arg2, arg3) == -1)
        return false;
    
    var _interract = true;
    var _list = scr_bresenhams_line_get_list(arg0, arg1, arg2, arg3);
    var _size = ds_list_size(_list);
    
    for (var i = 0; i < _size; i += 2)
    {
        var _is_enemy = false;
        var _x = ds_list_find_value(_list, i) * 26;
        var _y = ds_list_find_value(_list, i + 1) * 26;
        
        if (__is_undefined(_x) || __is_undefined(_y))
            continue;
        
        _x = scr_round_cell(_x) + 13;
        _y = scr_round_cell(_y) + 13;
        var _inst = scr_tile_get_instance(_x, _y, 0, 0);
        
        if (_inst && arg4 != _inst && object_is_ancestor(_inst.object_index, o_unit))
            _is_enemy = true;
        
        if (!scr_pat_prototype(_x, _y, 0, 0) && !_is_enemy)
        {
            continue;
        }
        else
        {
            _interract = false;
            break;
        }
    }
    
    _list = __dsDebuggerListDestroy(_list);
    return _interract;
}
