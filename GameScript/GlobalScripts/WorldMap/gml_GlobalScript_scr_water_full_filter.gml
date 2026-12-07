function scr_water_full_collision_filter()
{
    var _x = argument[0];
    var _y = argument[1];
    var _target_x = argument[2];
    var _target_y = argument[3];
    
    if (!scr_water_full_filter(_x, _y, _target_x, _target_y))
        return false;
    
    return scr_no_collision_filter(_x, _y, _target_x, _target_y);
}

function scr_water_full_collision_barrier_filter()
{
    var _x = argument[0];
    var _y = argument[1];
    var _target_x = argument[2];
    var _target_y = argument[3];
    
    if (!scr_barrier_filter(_x, _y, _target_x, _target_y))
        return false;
    
    return scr_water_full_collision_filter(_x, _y, _target_x, _target_y);
}

function scr_water_full_filter()
{
    var _x = argument[0];
    var _y = argument[1];
    var _target_x = argument[2];
    var _target_y = argument[3];
    var _isGround = scr_is_ground(_target_x, _target_y);
    
    if (_isGround == 0 || _isGround == -1 || position_meeting(_target_x, _target_y, o_coast_surface))
        return false;
    
    return true;
}
