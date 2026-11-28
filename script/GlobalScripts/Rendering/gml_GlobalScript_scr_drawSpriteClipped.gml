function scr_drawSpriteClipped(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8 = 1, arg9 = 1, arg10 = 16777215, arg11 = 1)
{
    var _spriteWidth = sprite_get_width(arg0) * arg8;
    var _spriteHeight = sprite_get_height(arg0) * arg9;
    var _spriteOffsetX = sprite_get_xoffset(arg0) * arg8;
    var _spriteOffsetY = sprite_get_yoffset(arg0) * arg9;
    
    if (rectangle_in_rectangle(arg2 - _spriteOffsetX, arg3 - _spriteOffsetY, arg2 + _spriteWidth, arg3 + _spriteHeight, arg4, arg5, arg6, arg7) == 1)
    {
        draw_sprite_ext(arg0, arg1, arg2, arg3, arg8, arg9, 0, arg10, arg11);
    }
    else
    {
        arg2 -= _spriteOffsetX;
        arg3 -= _spriteOffsetY;
        var _left = max(0, arg4 - arg2);
        var _right = max(0, (arg2 + _spriteWidth) - arg6);
        var _top = max(0, arg5 - arg3);
        var _bottom = max(0, (arg3 + _spriteHeight) - arg7);
        var _width = max(0, _spriteWidth - _left - _right);
        var _height = max(0, _spriteHeight - _top - _bottom);
        
        if (_width != 0 && _height != 0)
            draw_sprite_part_ext(arg0, arg1, _left / arg8, _top / arg9, _width / arg8, _height / arg9, arg2 + _left, arg3 + _top, arg8, arg9, arg10, arg11);
    }
}
