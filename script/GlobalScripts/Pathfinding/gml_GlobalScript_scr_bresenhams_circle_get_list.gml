function scr_bresenhams_circle_get_list(arg0, arg1, arg2, arg3)
{
    var _R = arg0;
    var _list = arg1;
    var _x = 0;
    var _x1 = arg2;
    var _x2 = arg3;
    var _y = _R;
    var _delta = 1 - (2 * _R);
    var _error = 0;
    
    while (_y >= 0)
    {
        ds_list_add(_list, [_x1 + (_x * 26), _x2 + (_y * 26)]);
        ds_list_add(_list, [_x1 + (_x * 26), _x2 - (_y * 26)]);
        ds_list_add(_list, [_x1 - (_x * 26), _x2 + (_y * 26)]);
        ds_list_add(_list, [_x1 - (_x * 26), _x2 - (_y * 26)]);
        _error = (2 * (_delta + _y)) - 1;
        
        if (_delta < 0 && _error <= 0)
        {
            _delta += ((2 * ++_x) + 1);
            continue;
        }
        
        if (_delta > 0 && _error > 0)
        {
            _delta -= ((2 * --_y) + 1);
            continue;
        }
        
        _delta += (2 * (++_x - --_y));
    }
    
    return _list;
}
