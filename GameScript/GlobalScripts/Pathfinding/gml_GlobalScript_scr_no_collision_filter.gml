function scr_no_collision_filter()
{
    var _x = argument[0];
    var _y = argument[1];
    var _target_x = argument[2];
    var _target_y = argument[3];
    
    if (_x == _target_x && _y == _target_y)
        return 1;
    
    if (scr_is_ground(_target_x, _target_y) == -1)
        return false;
    
    var _inst = scr_tile_get_instance(_target_x, _target_y, 0, 0);
    
    if (_inst)
    {
        if (variable_instance_exists(_inst, "placelist"))
        {
            if (array_length(_inst.placelist) > 2)
                return 0;
        }
    }
    
    if (_inst && scr_pat_prototype(_target_x, _target_y, 0, 0))
        return 0;
    
    return 1;
}

function scr_no_collision_not_instance_filter()
{
    var _x = argument[0];
    var _y = argument[1];
    var _target_x = argument[2];
    var _target_y = argument[3];
    
    if (_x == _target_x && _y == _target_y)
        return 1;
    
    if (scr_is_ground(_target_x, _target_y) == -1)
        return false;
    
    var _inst = scr_tile_get_instance(_target_x, _target_y, 0, 0);
    
    if (!_inst && scr_pat_prototype(_target_x, _target_y, 0, 0))
        return 0;
    
    return 1;
}

function scr_no_collision_filter_all()
{
    var _x = argument[0];
    var _y = argument[1];
    var _target_x = argument[2];
    var _target_y = argument[3];
    
    if (_x == _target_x && _y == _target_y)
        return 1;
    
    var _isGround = scr_is_ground(_target_x, _target_y);
    
    if (_isGround == -1 || _isGround == 0 || position_meeting(_target_x, _target_y, o_coast_surface))
        return false;
    
    if (scr_tile_get_instance(_target_x, _target_y))
        return false;
    
    if (scr_tile_mark_get_instance(_target_x, _target_y, false))
        return false;
    
    return 1;
}
