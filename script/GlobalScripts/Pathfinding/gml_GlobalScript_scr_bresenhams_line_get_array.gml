function scr_bresenhams_line_get_array()
{
    var x1 = argument[0] div 26;
    var y1 = argument[1] div 26;
    var x2 = argument[2] div 26;
    var y2 = argument[3] div 26;
    var oldX = x1;
    var oldY = y1;
    var i = x1;
    var j = y1;
    var count = 0;
    var _array;
    
    if (argument_count == 5)
        _array = argument[4];
    else
        _array = [];
    
    if (point_distance(x1, y1, x2, y2) == 0)
        return _array;
    
    do
    {
        if (abs(y2 - y1) > abs(x2 - x1))
        {
            if (y1 < y2)
                j += 1;
            else
                j -= 1;
            
            i = x1 + (((x2 - x1) * (j - y1)) / (y2 - y1));
        }
        else
        {
            if (x1 < x2)
                i += 1;
            else
                i -= 1;
            
            j = y1 + (((y2 - y1) * (i - x1)) / (x2 - x1));
        }
        
        var _i = ceil(i);
        var _j = ceil(j);
        
        if (_i != oldX || _j != oldY)
        {
            oldX = _i;
            oldY = _j;
            var _x = _i * 26;
            var _y = _j * 26;
            
            if ((_x > 0 && _x < room_width) && (_y > 0 && _y < room_height))
            {
                array_push(_array, _x, _y);
                var _fi = floor(i);
                var _fj = floor(j);
                
                if (_fi != _i || _fj != _i)
                    array_push(_array, _fi, _fj);
            }
        }
    }
    until (i == x2 && j == y2);
    
    return _array;
}
