function scr_globalmapCacheGet(arg0)
{
    var _cacheData = ds_map_find_value(global.globalmapCacheMap, arg0);
    
    if (!__is_undefined(_cacheData))
    {
        var _cacheImage = _cacheData[1];
        var _cacheImageType = _cacheData[2];
        
        switch (_cacheImageType)
        {
            case 0:
                if (!surface_exists(_cacheImage))
                {
                    scr_globalmapCacheRemove(arg0);
                    scr_globalmapCacheQueueRemove(arg0);
                    _cacheData = undefined;
                }
                
                break;
            
            case 1:
                if (!sprite_exists(_cacheImage))
                {
                    scr_globalmapCacheRemove(arg0);
                    _cacheData = undefined;
                }
                
                break;
        }
    }
    
    return _cacheData;
}
