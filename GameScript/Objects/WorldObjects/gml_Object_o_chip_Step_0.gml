var dumping = 1.1;
speed /= dumping;
image_alpha /= dumping;
image_angle += (speed * speed);
depth = (-y - speed) + 18;

if (y > (ystart + 10))
{
    speed = 0;
    gravity = 0;
}

if (image_alpha < 0.05)
    instance_destroy();

if (place_meeting(x, y, o_wall_parent))
{
    if (speed > 0)
    {
        x = xprevious;
        y = yprevious;
        direction += (180 + random_range(50, -50));
        speed /= 2;
    }
}
