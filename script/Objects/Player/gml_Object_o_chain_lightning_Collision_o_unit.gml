if (other.id == target && !is_execute)
{
    if (point_distance(x, y, target_x, target_y) <= 10)
    {
        var _target = target;
        
        if (can_reflect)
            target = scr_skill_reflection(target);
        
        if (target == _target)
        {
            is_execute = true;
            alarm[3] = 1;
            speed = 0;
            x = target_x;
            y = target_y;
        }
        else
        {
            scr_effect_create(1943, 1, _target, _target);
        }
    }
}
