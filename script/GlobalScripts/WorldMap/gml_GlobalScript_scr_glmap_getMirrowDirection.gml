function scr_glmap_getMirrowDirection(arg0)
{
    if (arg0.x == 0 && arg0.y == -1)
        return UnknownEnum.Value_3;
    
    if (arg0.x == -1 && arg0.y == 0)
        return UnknownEnum.Value_2;
    
    if (arg0.x == 1 && arg0.y == 0)
        return UnknownEnum.Value_1;
    
    if (arg0.x == 0 && arg0.y == 1)
        return UnknownEnum.Value_0;
    
    return NaN;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
