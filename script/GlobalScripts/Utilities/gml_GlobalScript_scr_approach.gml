function scr_approach(arg0, arg1, arg2)
{
    return arg0 + clamp(arg1 - arg0, -arg2, arg2);
}
