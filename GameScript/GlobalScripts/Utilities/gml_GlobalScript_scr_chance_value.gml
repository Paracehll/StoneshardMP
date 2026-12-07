function scr_chance_value(arg0, arg1 = 1, arg2 = 0)
{
    if (arg0 >= 100)
        return arg1;
    
    if (irandom(100) < max(arg0, 0))
        return arg1;
    
    return arg2;
}
