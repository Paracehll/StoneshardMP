function scr_adaptiveMenusGetSprite(arg0 = sprite_index)
{
    var _spriteName = sprite_get_name(arg0);
    var _spriteNew = __asset_get_index(_spriteName + "_" + string(global.cameraHeight));
    
    if (_spriteNew == -1 && global.resolution == "1280x800")
    {
        _spriteNew = __asset_get_index(_spriteName + "_360");
        __show_debug_message("SPRITE NAME ADAPTIVE: " + sprite_get_name(sprite_index));
    }
    
    if (_spriteNew != -1)
        arg0 = _spriteNew;
    
    return arg0;
}
