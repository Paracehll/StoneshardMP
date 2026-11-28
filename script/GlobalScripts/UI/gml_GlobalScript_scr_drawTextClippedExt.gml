function scr_drawTextClippedExt(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = 100, arg7 = 16777215, arg8 = global.f_dmg, arg9 = -1, arg10 = 0)
{
    if (arg1 >= (arg4 - arg3) && arg1 <= arg5)
        scr_drawTextExt(arg0, arg1, arg2, arg7, arg6, arg10, 0, arg8, 0.5, arg9);
}
