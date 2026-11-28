function scr_isInBounds(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    return arg0 <= arg6 && arg1 <= arg7 && (arg0 + arg2) >= arg4 && (arg1 + arg3) >= arg5;
}
