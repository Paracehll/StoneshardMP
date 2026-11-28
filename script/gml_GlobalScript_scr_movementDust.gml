function scr_movementDust(arg0 = 286, arg1 = other.id, arg2 = true)
{
    if (arg1 == other.id)
    {
        if (variable_instance_exists(arg1, "target") && instance_exists(arg1.target))
            arg1 = arg1.target;
    }
    
    var _dir = point_direction(x, y, arg1.x, arg1.y);
    var _repeat_count = arg2 ? choose(1, 1, 0, 2) : 1;
    
    repeat (_repeat_count)
    {
        with (scr_guiAnimation(arg0, 1, random_range(0.8, 1.3), choose(0, 0)))
        {
            x += random_range(-8, 8);
            y += random_range(-8, 8);
            image_angle = _dir;
            scale_update = false;
            image_xscale = -1;
            owner = -4;
        }
    }
}
