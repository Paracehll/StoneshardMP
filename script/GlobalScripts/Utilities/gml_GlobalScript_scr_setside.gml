function scr_setside(arg0, arg1 = false)
{
    if (!instance_exists(arg0))
        return 1;
    
    if (arg0.x == x)
        return 1;
    
    if (abs(arg0.x - x) < 5)
        return 1;
    
    if (arg0.x > x)
        image_xscale = -1;
    else
        image_xscale = 1;
    
    if (arg1)
        image_xscale *= -1;
}
