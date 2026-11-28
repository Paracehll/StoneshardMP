function scr_glmap_getZone(arg0, arg1, arg2)
{
    for (var i = 0; i < array_length(arg0); i++)
    {
        var zone = arg0[i];
        
        if (arg1 >= zone.rangeX.Min && arg1 < zone.rangeX.Max && arg2 >= zone.rangeY.Min && arg2 < zone.rangeY.Max)
            return zone;
    }
    
    return arg0[0];
}
