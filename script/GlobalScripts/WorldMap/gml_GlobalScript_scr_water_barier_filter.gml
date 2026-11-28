function scr_water_barier_filter()
{
    var _x = argument[0];
    var _y = argument[1];
    var _target_x = argument[2];
    var _target_y = argument[3];
    
    if (scr_is_ground(_target_x, _target_y) == -1)
        return false;
    
    return scr_barrier_filter(_x, _y, _target_x, _target_y);
}
