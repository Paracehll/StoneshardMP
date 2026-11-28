image_angle = direction;

if (y > yy)
{
    depth = -y + 22;
    speed = 0;
    gravity = 0;
    instance_create_depth(x, y, 0, o_acidfx);
    image_alpha = 0;
    alpha = image_alpha * 0.75;
    lumalpha = alpha;
    
    if (image_alpha < 0.01)
        instance_destroy();
    
    if (!scr_is_ground(x, y))
        instance_destroy();
}
else
{
    depth = -y - 22;
}

var _wall = instance_place(x, y, o_wall_parent);

if (_wall)
{
    if (speed > 0)
    {
        if (!_wall.edge_draw)
        {
            x = xprevious;
            speed /= 2;
        }
    }
}
