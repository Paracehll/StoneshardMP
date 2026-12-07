event_inherited();
image_xscale = 1;

if (instance_exists(point))
    image_angle = point_direction(x, y, point.x, point.y) + 180;
