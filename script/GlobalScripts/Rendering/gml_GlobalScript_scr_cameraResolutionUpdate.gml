function scr_cameraResolutionUpdate()
{
    if (__is_undefined(scr_cameraResolutionGet(global.resolution)))
    {
        global.resolution = ds_list_find_value(global.resolutionsOrderList, 0);
        var _resolutionsOrderListSize = ds_list_size(global.resolutionsOrderList);
        
        for (var _i = 1; _i < _resolutionsOrderListSize; _i++)
        {
            var _resolutionKey = ds_list_find_value(global.resolutionsOrderList, _i);
            _resolutionDataArray = scr_cameraResolutionGet(_resolutionKey);
            _resolutionWidth = _resolutionDataArray[0];
            _resolutionHeight = _resolutionDataArray[1];
            
            if (global.display_width == _resolutionWidth && global.display_height == _resolutionHeight)
            {
                global.resolution = _resolutionKey;
                break;
            }
        }
        
        var _resolutionDataArray = scr_cameraResolutionGet();
        var _resolutionWidth = _resolutionDataArray[0];
        var _resolutionHeight = _resolutionDataArray[1];
        
        if (global.display_width <= _resolutionWidth || global.display_height <= _resolutionHeight)
            global.displayMode = "fullscreenBorderless";
    }
    
    global.resolutionHigh = scr_cameraResolutionHigh();
    __show_debug_message("[CAMERA - RESOLUTION] UPDATED: " + string(global.resolution));
}
