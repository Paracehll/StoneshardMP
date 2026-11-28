function sprite_get_index(arg0, arg1 = 9502)
{
    arg0 = string(arg0);
    var _spriteIndex = __asset_get_index(arg0);
    return (_spriteIndex == -1) ? arg1 : _spriteIndex;
}
