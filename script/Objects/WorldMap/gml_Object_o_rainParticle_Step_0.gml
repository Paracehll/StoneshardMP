event_inherited();
x += hspd;
y += vspd;

if (y > borderBottom)
{
    if (x >= 0 && x <= room_width && y >= 0 && y <= room_height)
    {
        if (scr_is_ground(x, y) == -1)
            instance_create_depth(x, y, 0, o_waterround);
        else
            instance_create_depth(x, y, 0, o_raindrop);
    }
    
    instance_destroy();
}
