depth = (-y + 18) - (ystart - y);
image_angle += speed;

if (y > ystart)
{
    if (scr_is_ground(x, y) == -1)
    {
        instance_create_depth(x, y, 0, o_water_bilp);
        instance_destroy();
    }
    else if (speed > 1)
    {
        vspeed *= -1;
        speed /= 1.6;
        
        if (needBlood)
            scr_blood_emit(3, 6, random(360), 15);
    }
    else
    {
        speed = 0;
        gravity = 0;
    }
}
else if (needBlood)
{
    scr_blood_emit(0, 3, random(360), 1);
}

if (speed > 0)
{
    var _collision = ds_grid_get(o_controller.wallgrid, x div 26, y div 26) || place_meeting(x, y, o_barrier);
    
    if (_collision)
    {
        x = xprevious;
        y = yprevious;
        speed /= 2;
    }
}
