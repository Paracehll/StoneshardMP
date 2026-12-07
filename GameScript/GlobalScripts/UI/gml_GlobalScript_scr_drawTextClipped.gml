function scr_drawTextClipped(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = 16777215, arg7 = global.f_dmg, arg8 = 0, arg9 = 0)
{
    var _checkY = arg1;
    
    if (arg9 == 1)
        _checkY -= (arg3 / 2);
    else if (arg9 == 2)
        _checkY -= arg3;
    
    if (_checkY >= (arg4 - arg3) && _checkY <= arg5)
        scr_drawText(arg0, arg1, arg2, arg6, arg8, arg9, arg7);
}
