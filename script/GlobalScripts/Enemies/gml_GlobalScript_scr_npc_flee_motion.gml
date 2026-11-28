function scr_npc_flee_motion(arg0, arg1, arg2)
{
    var _dir = point_direction(arg0, arg1, x, y);
    var _dir_accum = 0;
    var _in_wall = false;
    var _b = 260;
    var _x, _y;
    
    while (true)
    {
        _x = x + (dcos(_dir + _dir_accum) * arg2 * 2);
        _y = y - (dsin(_dir + _dir_accum) * arg2 * 2);
        
        if (_x >= _b && _y >= _b && _x < (room_width - _b) && _y < (room_height - _b))
            return [_x - x, _y - y];
        
        _x = x + (dcos(_dir + _dir_accum) * arg2);
        _y = y - (dsin(_dir + _dir_accum) * arg2);
        
        if (_x >= _b && _y >= _b && _x < (room_width - _b) && _y < (room_height - _b))
            return [_x - x, _y - y];
        
        _x = x + (dcos(_dir - _dir_accum) * arg2 * 2);
        _y = y - (dsin(_dir - _dir_accum) * arg2 * 2);
        
        if (_x >= _b && _y >= _b && _x < (room_width - _b) && _y < (room_height - _b))
            return [_x - x, _y - y];
        
        _x = x + (dcos(_dir - _dir_accum) * arg2);
        _y = y - (dsin(_dir - _dir_accum) * arg2);
        
        if (_x >= _b && _y >= _b && _x < (room_width - _b) && _y < (room_height - _b))
            return [_x - x, _y - y];
        
        _dir_accum += 10;
        
        if (_dir_accum > 180)
        {
            _in_wall = true;
            break;
        }
    }
    
    return [_x - x, _y - y];
}
