function scr_normalizeImageIndex(arg0, arg1)
{
    var _spriteNumber = sprite_get_number(arg0);
    
    if (arg1 < 0)
        arg1 = _spriteNumber - 1 - abs((arg1 + 1) % _spriteNumber);
    else
        arg1 %= _spriteNumber;
    
    return arg1;
}
