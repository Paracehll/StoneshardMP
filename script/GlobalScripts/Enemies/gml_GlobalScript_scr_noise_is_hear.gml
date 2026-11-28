function scr_noise_is_hear(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var _dist = scr_noise_distance_check(arg0, arg1, arg2, arg3, arg5);
    var _dir = point_direction(arg0, arg1, arg2, arg3);
    var _fix_factor = 1;
    
    if (!(arg0 == arg2 || arg1 == arg3))
        _fix_factor = max(abs(dsin(_dir)), abs(dcos(_dir)));
    
    var _result = _dist <= math_round((arg4 * _fix_factor) - 1);
    return _result;
}
