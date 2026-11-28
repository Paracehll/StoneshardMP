function lerp_ext(arg0, arg1, arg2, arg3 = 0)
{
    var _result = lerp(arg0, arg1, arg2);
    
    if (abs(_result - arg1) <= arg3)
        return arg1;
    else
        return _result;
}
