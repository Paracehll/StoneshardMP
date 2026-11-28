function scr_water_filter(arg0, arg1, arg2 = arg0, arg3 = arg1)
{
    if (scr_is_ground(arg2, arg3) == -1)
        return false;
    
    return true;
}
