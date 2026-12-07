function scr_path_raycast_filter(arg0, arg1, arg2, arg3, arg4 = -4)
{
    if (scr_is_ground(arg2, arg3) == -1)
        return false;
    
    var _interract = true;
    var _raycast_array = scr_raycast_mod_array(arg0 div 26, arg1 div 26, arg2 div 26, arg3 div 26, true, true);
    var _lenght = array_length(_raycast_array);
    
    for (var i = 1; i < _lenght; i++)
    {
        var _x = _raycast_array[i][0];
        var _y = _raycast_array[i][1];
        var _is_enemy = false;
        
        if (__is_undefined(_x) || __is_undefined(_y))
            continue;
        
        _x = _x * 26;
        _y = _y * 26;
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
    
    return _interract;
}
