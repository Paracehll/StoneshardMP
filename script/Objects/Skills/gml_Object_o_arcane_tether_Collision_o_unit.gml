if (other.id == target && !is_execute)
{
    if (point_distance(x, y, target_x, target_y) < 13)
    {
        is_execute = true;
        alarm[3] = 20;
        alarm[4] = 1;
        _image_index = 0;
        x = target.x;
        speed = 0;
    }
}
else if (other.id == owner && is_execute == 2)
{
    instance_destroy();
}
