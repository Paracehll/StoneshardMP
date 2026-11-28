function angle_in_range(arg0, arg1, arg2)
{
    arg0 = angle_normalize(arg0);
    arg1 = angle_normalize(arg1);
    arg2 = angle_normalize(arg2);
    
    if (arg1 >= arg2)
        return arg0 >= arg1 || arg0 <= arg2;
    else
        return arg0 >= arg1 && arg0 <= arg2;
}
