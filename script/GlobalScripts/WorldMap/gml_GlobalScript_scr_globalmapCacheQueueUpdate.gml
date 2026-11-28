function scr_globalmapCacheQueueUpdate()
{
    var _queueListSize = ds_list_size(global.globalmapCacheQueueList);
    
    if (_queueListSize)
    {
        var _timer = get_timer();
        var _queueKey = ds_list_find_value(global.globalmapCacheQueueList, 0);
        var _cacheData = scr_globalmapCacheGet(_queueKey);
        
        if (!__is_undefined(_cacheData))
        {
            var _cacheImage = _cacheData[1];
            var _cacheImageType = _cacheData[2];
            
            if (_cacheImageType == 0 && surface_exists(_cacheImage))
            {
                _cacheData[1] = sprite_create_from_surface(_cacheImage, 0, 0, surface_get_width(_cacheImage), surface_get_height(_cacheImage), false, false, 0, 0);
                _cacheData[2] = 1;
                ds_map_set(global.globalmapCacheMap, _queueKey, _cacheData);
                surface_free(_cacheImage);
            }
        }
        
        ds_list_delete(global.globalmapCacheQueueList, 0);
        
        if (ds_list_size(global.globalmapCacheQueueList))
        {
            with (o_globalmapCacheQueueController)
                alarm[0] = delay;
        }
        
        __show_debug_message("[GLOBALMAP CACHE] " + _queueKey + " SURFACE TO SPRITE TIME: " + string(get_timer() - _timer));
    }
}
