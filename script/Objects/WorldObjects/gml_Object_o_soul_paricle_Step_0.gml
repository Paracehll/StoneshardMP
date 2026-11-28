image_angle = direction;

if (y > yy)
{
    depth = -y + 22;
    speed = 0;
    gravity = 0;
    image_alpha /= 1.01;
    alpha = image_alpha * 0.75;
    lumalpha = alpha;
    
    if (image_alpha < 0.004)
        instance_destroy();
    
    if (!scr_is_ground(x, y))
        instance_destroy();
}
else
{
    depth = -y - 22;
}
