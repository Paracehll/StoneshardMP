depth = -y - 78;

if (instance_exists(target))
{
    var _array = scr_findMaskCenter(target);
    direction = point_direction(x, y, _array[0], _array[1]);
    target_x = _array[0];
    target_y = _array[1];
    
    if (is_missile)
    {
        if (object_is_ancestor(target.object_index, o_door_parent))
        {
            if (collision_point(x, y, target, 0, 0))
            {
                event_user(0);
                is_execute = true;
                instance_destroy();
            }
        }
    }
}
else
{
    instance_destroy();
}

image_angle = direction;
