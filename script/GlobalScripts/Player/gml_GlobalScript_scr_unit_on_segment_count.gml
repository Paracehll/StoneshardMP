function scr_unit_on_segment_count(arg0, arg1, arg2, arg3, arg4 = false, arg5 = false)
{
    if (!arg5)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
        arg2 = arg2 div 26;
        arg3 = arg3 div 26;
    }
    
    var _result = 0;
    var _ray_array = scr_raycast_array(arg0, arg1, arg2, arg3);
    var _ray_count = array_length(_ray_array);
    var _unit_array;
    
    if (arg4)
        _unit_array = scr_enemy_find_ally_target(true, false, 100, false, true, true);
    else
        _unit_array = scr_enemy_count_around(100, false, false, false, id, false, true, -1);
    
    var _unit_count = array_length(_unit_array);
    
    for (var i = 0; i < _unit_count; i++)
    {
        with (_unit_array[i])
        {
            var _ux = x div 26;
            var _uy = y div 26;
            
            for (var j = 0; j < _ray_count; j++)
            {
                if (_ux == _ray_array[j][0] && _uy == _ray_array[j][1])
                {
                    _result++;
                    break;
                }
            }
        }
    }
    
    return _result;
}
