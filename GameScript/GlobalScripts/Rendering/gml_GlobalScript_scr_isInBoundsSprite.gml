function scr_isInBoundsSprite(arg0, arg1, arg2, arg3)
{
    var _spriteWidth = sprite_width;
    var _spriteHeight = sprite_height;
    var _spriteOffsetX = sprite_xoffset;
    var _spriteOffsetY = sprite_yoffset;
    
    if (image_xscale < 0)
    {
        _spriteWidth *= -1;
        _spriteOffsetX = _spriteWidth + _spriteOffsetX;
    }
    
    if (image_yscale < 0)
    {
        _spriteHeight *= -1;
        _spriteOffsetY = _spriteHeight + _spriteOffsetY;
    }
    
    var _left = x - _spriteOffsetX;
    var _top = y - _spriteOffsetY;
    var _right = _left + _spriteWidth;
    var _bottom = _top + _spriteHeight;
    return _left <= arg2 && _top <= arg3 && _right >= arg0 && _bottom >= arg1;
}
