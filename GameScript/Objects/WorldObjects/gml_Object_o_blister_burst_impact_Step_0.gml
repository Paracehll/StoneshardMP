if (image_index > luft && !is_created && instance_exists(owner))
{
    var _target = scr_tile_get_instance(xx, yy, 0, 0);
    
    if (!_target)
    {
    }
    else if (instance_exists(_target) && scr_can_be_broken(_target))
    {
        if (scr_skill_check_target_repeat(_target))
            event_user(1);
    }
    
    var dur = 6;
    var _dir = point_direction(owner.x, owner.y, x, y);
    var _x = xx - 13;
    var _y = yy - 13;
    _target = scr_tile_get_instance(_x, _y);
    
    if ((!_target && !scr_pat_prototype(_x, _y)) || (instance_exists(_target) && object_is_ancestor(_target.object_index, o_unit)))
    {
        with (instance_create_depth(_x, _y, 0, o_blood_puddle))
        {
            owner = other.owner;
            duration = dur;
        }
    }
    
    is_created = true;
}
