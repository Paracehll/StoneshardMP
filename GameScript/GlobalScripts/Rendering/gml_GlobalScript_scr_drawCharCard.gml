function scr_drawCharCard(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9 = false, arg10 = 0, arg11 = 0, arg12 = 0, arg13 = 0)
{
    var _avatarX = 2;
    var _avatarY = 2;
    var _textAreaX = 42 + arg8;
    var _textAreaY = 1 + arg8;
    var _nameHeight = scr_stringGetHeightExt(arg4, arg6, global.f_digits) - 2;
    var _classHeight = scr_stringGetHeight(arg5);
    
    if (arg9)
    {
        scr_drawSpriteClipped(arg2, 0, arg0, arg1, arg10, arg11, arg12, arg13);
        scr_drawSpriteClipped(arg3, 0, arg0 + _avatarX, arg1 + _avatarY, arg10, arg11, arg12, arg13);
        
        if (_nameHeight)
            scr_drawTextClippedExt(arg0 + _textAreaX, arg1 + _textAreaY, arg4, _nameHeight, arg11, arg13, arg6, 16777215, global.f_digits);
        
        if (_classHeight)
            scr_drawTextClipped(arg0 + _textAreaX, arg1 + _textAreaY + _nameHeight, arg5, _classHeight, arg11, arg13, make_colour_rgb(149, 121, 106));
    }
    else
    {
        draw_sprite(arg2, 0, arg0, arg1);
        draw_sprite(arg3, 0, arg0 + _avatarX, arg1 + _avatarY);
        
        if (_nameHeight)
            scr_drawTextExt(arg0 + _textAreaX, arg1 + _textAreaY, arg4, 16777215, arg6, 0, 0, global.f_digits);
        
        if (_classHeight)
            scr_drawText(arg0 + _textAreaX, arg1 + _textAreaY + _nameHeight, arg5, make_colour_rgb(149, 121, 106));
    }
}
