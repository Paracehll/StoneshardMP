if (__is_undefined(target))
    target = -4;

if (instance_exists(target))
{
    target_x = target.x;
    target_y = target.y;
    total_distance = point_distance(x, y, target_x, target_y);
    
    if (!is_visible(target) && !is_visible(owner))
    {
        x = target_x;
        y = target_y;
    }
}
else
{
    instance_destroy(id, false);
}
