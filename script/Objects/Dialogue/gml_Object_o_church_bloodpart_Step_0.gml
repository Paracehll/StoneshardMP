image_angle = direction;
depth = -y - 30;
speed /= 1.06;
gravity_direction = point_direction(x, y, xx, yy);

if (point_distance(x, y, xx, yy) <= 25)
{
    instance_destroy();
    instance_create_depth(x + irandom_range(-3, 3), y + irandom_range(-3, 3), 0, o_endable_blood);
}
