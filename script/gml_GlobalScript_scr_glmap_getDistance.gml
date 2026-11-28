function scr_glmap_getDistance(arg0, arg1)
{
    return sqrt(power(arg1.x - arg0.x, 2) + power(arg1.y - arg0.y, 2));
}
