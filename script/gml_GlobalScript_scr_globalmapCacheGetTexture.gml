function scr_globalmapCacheGetTexture(arg0)
{
    var _cacheData = scr_globalmapCacheGet(arg0);
    var _texture = pointer_null;
    
    if (!__is_undefined(_cacheData))
    {
        var _cacheImage = _cacheData[1];
        var _cacheImageType = _cacheData[2];
        
        switch (_cacheImageType)
        {
            case 0:
                _texture = surface_get_texture(_cacheImage);
                break;
            
            case 1:
                _texture = sprite_get_texture(_cacheImage, 0);
                break;
        }
    }
    
    return _texture;
}
