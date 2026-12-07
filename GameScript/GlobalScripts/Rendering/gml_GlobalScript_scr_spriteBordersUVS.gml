function scr_spriteBordersUVS(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var _spriteWidth = sprite_get_width(arg0);
    var _spriteHeight = sprite_get_height(arg0);
    var _uvs = sprite_get_uvs(arg0, arg1);
    var _uvsLeft = _uvs[0];
    var _uvsTop = _uvs[1];
    var _uvsRight = _uvs[2];
    var _uvsBottom = _uvs[3];
    var _trimLeft = _uvs[4];
    var _trimTop = _uvs[5];
    var _trimPercentX = _uvs[6];
    var _trimPercentY = _uvs[7];
    var _trimWidth = _spriteWidth * _trimPercentX;
    var _trimHeight = _spriteHeight * _trimPercentY;
    var _trimRight = _trimLeft + _trimWidth;
    var _trimBottom = _trimTop + _trimWidth;
    
    if (__is_undefined(arg2))
        arg2 = 0;
    
    if (__is_undefined(arg3))
        arg3 = 0;
    
    if (__is_undefined(arg4))
        arg4 = _spriteWidth;
    
    if (__is_undefined(arg5))
        arg5 = _spriteHeight;
    
    arg2 = clamp(arg2 - _trimLeft, 0, _trimWidth);
    arg3 = clamp(arg3 - _trimTop, 0, _trimHeight);
    arg4 = clamp(arg4 - _trimLeft, 0, _trimWidth);
    arg5 = clamp(arg5 - _trimTop, 0, _trimHeight);
    return [scr_convertToNewRange(arg2, _uvsLeft, _uvsRight, 0, _trimWidth), scr_convertToNewRange(arg3, _uvsTop, _uvsBottom, 0, _trimHeight), scr_convertToNewRange(arg4, _uvsLeft, _uvsRight, 0, _trimWidth), scr_convertToNewRange(arg5, _uvsTop, _uvsBottom, 0, _trimHeight)];
}
