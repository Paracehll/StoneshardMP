function scr_qualityBgGetSprite(arg0, arg1)
{
    var _spriteName = "s_qualityBG_" + string(arg0) + "x" + string(arg1);
    var _spriteIndex = __asset_get_index(_spriteName);
    
    if (_spriteIndex)
        return _spriteIndex;
    else
        return -4;
}
