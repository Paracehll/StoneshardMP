function scr_bresenhams_line_get_list()
{
    var x1 = argument[0] div 26;
    var y1 = argument[1] div 26;
    var x2 = argument[2] div 26;
    var y2 = argument[3] div 26;
    var i = x1;
    var j = y1;
    var _rWidth = room_width div 26;
    var _rHeight = room_height div 26;
    var _list;
    
    if (argument_count == 5)
        _list = argument[4];
    else
        _list = __dsDebuggerListCreate();
    
    if (point_distance(x1, y1, x2, y2) == 0)
        return _list;
    
    var _dx = x2 - x1;
    var _dy = y2 - y1;
    var _abs_dx = abs(_dx);
    var _abs_dy = abs(_dy);
    var _x_diff = x1 < x2;
    var _y_diff = y1 < y2;
    
    do
    {
        if (_abs_dy > _abs_dx)
        {
            if (_y_diff)
                j += 1;
            else
                j -= 1;
            
            i = x1 + ((_dx * (j - y1)) / _dy);
        }
        else
        {
            if (_x_diff)
                i += 1;
            else
                i -= 1;
            
            j = y1 + ((_dy * (i - x1)) / _dx);
        }
        
        var _i = (i div 1) + ((i % 1) > 0.5);
        var _j = (j div 1) + ((j % 1) > 0.5);
        var _x = _i;
        var _y = _j;
        
        if ((_x >= 0 && _x <= _rWidth) && (_y >= 0 && _y <= _rHeight))
            ds_list_add(_list, _x, _y);
    }
    until (i == x2 && j == y2);
    
    return _list;
}
