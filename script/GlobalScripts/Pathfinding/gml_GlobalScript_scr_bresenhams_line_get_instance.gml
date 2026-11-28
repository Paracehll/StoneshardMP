function scr_bresenhams_line_get_instance(arg0, arg1)
{
    var _list = scr_bresenhams_line_get_list(argument[0].x, argument[0].y, argument[1].x, argument[1].y);
    var _inst = -4;
    var _x = 0;
    var _y = 0;
    
    for (var i = 0; i < ds_list_size(_list); i += 2)
    {
        _x = ds_list_find_value(_list, i) * 26;
        _y = ds_list_find_value(_list, i + 1) * 26;
        
        if (__is_undefined(_x) || __is_undefined(_y))
        {
            continue;
        }
        else
        {
            _x = scr_round_cell(_x) + 13;
            _y = scr_round_cell(_y) + 13;
            break;
        }
    }
    
    if (_x != 0 && _y != 0)
        _inst = scr_tile_get_instance(_x, _y, 0, 0);
    
    _list = __dsDebuggerListDestroy(_list);
    return _inst;
}
