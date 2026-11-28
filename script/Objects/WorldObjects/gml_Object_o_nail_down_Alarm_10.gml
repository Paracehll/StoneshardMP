if (instance_exists(owner) && instance_exists(target))
{
    var _dir = point_direction(target.x, target.y, owner.x, owner.y);
    
    if (scr_tile_distance_min(target, owner) > 1)
    {
        with (target)
        {
            with (scr_guiAnimation(1107, 1, 1, 0))
            {
                scr_set_lt();
                image_angle = _dir;
            }
        }
    }
    else
    {
        with (target)
        {
            with (scr_guiAnimation(1103, 1, 1, 0))
            {
                scr_set_lt();
                image_angle = _dir;
            }
        }
    }
}

event_inherited();
