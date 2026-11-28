function scr_checking_allies_on_trajectory(arg0)
{
    var _points = 0;
    var _list = scr_bresenhams_line_get_list(x, y, target.x, target.y);
    var _size = ds_list_size(_list) - 2;
    
    for (var i = 0; i < _size; i += 2)
    {
        var _x = ds_list_find_value(_list, i) * 26;
        var _y = ds_list_find_value(_list, i + 1) * 26;
        
        if (__is_undefined(_x) || __is_undefined(_y))
            continue;
        
        var _inst = scr_tile_get_instance(_x, _y, 0, 0);
        
        if (instance_exists(_inst) && _inst != id)
        {
            if (object_is_ancestor(_inst.object_index, o_enemy))
                _points -= 25;
        }
    }
    
    _list = __dsDebuggerListDestroy(_list);
    return _points;
}
