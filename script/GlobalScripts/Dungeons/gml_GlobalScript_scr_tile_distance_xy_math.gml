function scr_tile_distance_xy_math(arg0, arg1, arg2, arg3, arg4 = false)
{
    if (!arg4)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
        arg2 = arg2 div 26;
        arg3 = arg3 div 26;
    }
    
    return max(1, floor(point_distance(arg0, arg1, arg2, arg3)));
}
