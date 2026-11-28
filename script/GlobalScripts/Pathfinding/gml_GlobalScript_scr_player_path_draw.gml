function scr_player_path_draw(arg0, arg1, arg2, arg3 = 1, arg4 = 0, arg5 = 0, arg6 = false)
{
    if (scr_check_keyboard_array(0) || scr_check_keyboard_array(1) || scr_check_keyboard_array(2) || scr_check_keyboard_array(3) || scr_check_keyboard_array(4) || scr_check_keyboard_array(5) || scr_check_keyboard_array(6) || scr_check_keyboard_array(7))
        return 0;
    
    var _previousX = path_get_point_x(arg0, arg3 - 1);
    var _previousY = path_get_point_y(arg0, arg3 - 1);
    
    if (arg6)
    {
        _previousX = ((_previousX div 26) * 26) + 13;
        _previousY = ((_previousY div 26) * 26) + 13;
    }
    
    for (var i = arg3; i < (path_get_number(arg0) - arg5); i++)
    {
        var _scale = 0.9 + (arg1 * cos((-current_time / 200) + (i / 2)));
        var _xx = path_get_point_x(arg0, i);
        var _yy = path_get_point_y(arg0, i);
        
        if (arg6)
        {
            _xx = ((_xx div 26) * 26) + 13;
            _yy = ((_yy div 26) * 26) + 13;
        }
        
        var _pointInFog = scr_isInFog(_xx - 13, _yy - 13, false);
        
        if ((i + arg4) < path_get_number(arg0) && !_pointInFog)
        {
            if (_xx != _previousX && _yy != _previousY)
            {
                var _differenceX = _xx - _previousX;
                var _differenceY = _yy - _previousY;
                draw_sprite_ext(s_waypoint, 0, _previousX + (_differenceX / 2), _previousY + (_differenceY / 2), _scale, _scale, 0, c_white, arg2);
            }
            
            if (global.ruler == 1)
                scr_drawText(_xx, _yy, string(i), 8421504, 1, 1, global.f_digits);
            else
                draw_sprite_ext(s_waypoint, 0, _xx, _yy, _scale, _scale, 0, c_white, arg2);
        }
        
        _previousX = _xx;
        _previousY = _yy;
    }
}
