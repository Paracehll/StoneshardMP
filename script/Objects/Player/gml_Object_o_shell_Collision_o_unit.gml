if (other.id == target && !is_execute)
{
    if (point_distance(x, y, target_x, target_y) < 13)
    {
        var _target = target;
        
        if (can_reflect)
            target = scr_skill_reflection(target);
        
        if (target == _target)
        {
            event_user(0);
            is_execute = true;
            instance_destroy();
        }
    }
}
