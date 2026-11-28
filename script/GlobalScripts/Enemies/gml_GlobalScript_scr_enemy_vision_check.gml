function scr_enemy_vision_check(arg0, arg1 = id, arg2 = false)
{
    if (!instance_exists(arg0))
        return false;
    
    var _distance = 9999;
    
    if (arg2)
        _distance = scr_tile_distance_math(arg1, arg0);
    else
        _distance = scr_tile_distance_min(arg1, arg0);
    
    var _result = false;
    
    if (arg1.is_vision_raycast_force)
        _result = _distance <= arg1.VSN && scr_enemy_line_of_sight(arg1, arg0.grid_x, arg0.grid_y, arg1.los_flags);
    else
        _result = _distance <= arg1.VSN;
    
    return _result;
}
