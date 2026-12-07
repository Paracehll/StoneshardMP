function scr_globalmapBatchDrawArray(arg0, arg1, arg2, arg3, arg4, arg5 = 16777215, arg6 = 1, arg7 = 0, arg8 = 0, arg9 = 0)
{
    var _borderLeft = arg1 * 52;
    var _borderTop = arg2 * 52;
    var _borderRight = arg3 * 52;
    var _borderBottom = arg4 * 52;
    var _arrayLength = array_length(arg0);
    
    for (var _i = 0; _i < _arrayLength; _i += 6)
    {
        var _spriteIndex = arg0[_i];
        var _spriteX = arg0[_i + 2];
        var _spriteY = arg0[_i + 3];
        var _spriteWidth = sprite_get_width(_spriteIndex);
        var _spriteHeight = sprite_get_height(_spriteIndex);
        
        if (scr_isInBounds(_spriteX, _spriteY, _spriteWidth, _spriteHeight, _borderLeft, _borderTop, _borderRight, _borderBottom))
            draw_sprite_ext(_spriteIndex, arg0[_i + 1] + arg9, _spriteX + arg7, _spriteY + arg8, arg0[_i + 4], arg0[_i + 5], 0, arg5, 1);
    }
}
