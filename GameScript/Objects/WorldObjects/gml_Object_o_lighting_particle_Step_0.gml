image_angle = direction;

if (y > yy)
{
    depth = -y + 22;
    image_angle = 0;
    speed = 0;
    gravity = 0;
    image_alpha /= 1.05;
    image_yscale = image_alpha;
    alpha = image_alpha * 0.8;
    lumalpha = alpha * 0.8;
    
    if (image_alpha < 0.05)
        instance_destroy();
    
    if (!scr_is_ground(x, y))
        instance_destroy();
}
else
{
    depth = -y - 22;
}
