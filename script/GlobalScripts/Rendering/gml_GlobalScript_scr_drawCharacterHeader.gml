function scr_drawCharacterHeader(arg0, arg1, arg2, arg3, arg4, arg5 = 1, arg6 = 1)
{
    var _textOffsetX = 0;
    
    if (arg5 == 2)
        _textOffsetX = arg3;
    else if (arg5 == 1)
        _textOffsetX = arg3 / 2;
    
    scr_drawText(arg0 + _textOffsetX, (arg1 + (arg4 / 2)) - (4 * arg6), arg2, 16777215, arg5, 1, global.f_digits, 0.5 * arg6);
    scr_hoversDrawLine(arg0, arg1 + (arg4 / 2) + (4 * arg6), arg3, 4 * arg6, arg6);
}
