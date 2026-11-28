exit;
var _cameraReset = false;

if (global.displayMode == "windowed" || global.displayMode == "fullscreenBorderless")
{
    var _windowWidth = window_get_width();
    var _windowHeight = window_get_height();
    var _resolutionDataArray = scr_cameraResolutionGet();
    
    if (_windowWidth != _resolutionDataArray[0] || _windowHeight != _resolutionDataArray[1])
    {
        __show_debug_message("[CAMERA] TRY TO FIX WINDOW SIZE ISSUE");
        _cameraReset = true;
    }
}
else
{
    var _windowWidth = window_get_width();
    var _windowHeight = window_get_height();
    
    if (_windowWidth > 0 && _windowHeight > 0)
    {
        var _windowX = window_get_x();
        var _windowY = window_get_y();
        
        if (_windowWidth != display_get_width() || _windowHeight != display_get_height())
        {
            __show_debug_message("[CAMERA] TRY TO FIX FULLSCREEN ISSUE");
            window_set_fullscreen(false);
            _cameraReset = true;
        }
    }
}

if (_cameraReset)
    scr_cameraReset();
else
    alarm[11] = room_speed;
