function scr_globalmapCacheDraw(arg0, arg1, arg2, arg3, arg4, arg5 = 16777215, arg6 = 1)
{
    var _cacheData = scr_globalmapCacheGet(arg0);
    
    if (!__is_undefined(_cacheData))
    {
        var _cacheImage = _cacheData[1];
        var _cacheImageType = _cacheData[2];
        
        switch (_cacheImageType)
        {
            case 0:
                draw_surface_ext(_cacheImage, arg1, arg2, arg3, arg4, 0, arg5, arg6);
                break;
            
            case 1:
                draw_sprite_ext(_cacheImage, 0, arg1, arg2, arg3, arg4, 0, arg5, arg6);
                break;
        }
    }
}
