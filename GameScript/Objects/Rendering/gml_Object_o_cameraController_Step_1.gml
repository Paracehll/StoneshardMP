var _winPressed = keyboard_check_direct(91) || keyboard_check_direct(92);
var _shiftPressed = keyboard_check_direct(vk_lshift) || keyboard_check_direct(vk_rshift);
var _arrowPressed = keyboard_check_direct(vk_left) || keyboard_check_direct(vk_right) || keyboard_check_direct(vk_up) || keyboard_check_direct(vk_down);

if (wsaPressed)
{
    if (!_winPressed || !_shiftPressed || !_arrowPressed)
        wsaPressed = false;
}
else if (_winPressed && _shiftPressed && _arrowPressed)
{
    wsaPressed = true;
    wsaUpdate = true;
    __show_debug_message("[CAMERA - WINDOW] WIN + SHIFT + ARROW PRESSED - DISPLAY CHANGE");
}

var _altPressed = keyboard_check_direct(vk_lalt) || keyboard_check_direct(vk_ralt);
var _enterPressed = keyboard_check_direct(vk_enter);

if (aePressed)
{
    if (!_altPressed || !_enterPressed)
        aePressed = false;
}
else if (_altPressed && _enterPressed)
{
    aePressed = true;
    aeUpdate = true;
    __show_debug_message("[CAMERA - DISPLAY] ALT + ENTER PRESSED - MODE UPDATE");
}

if (window_has_focus() && !reset)
{
    if (wsaUpdate)
    {
        alarm[10] = 15;
        alarm[2] = 30;
        wsaUpdate = false;
    }
    
    if (aeUpdate)
    {
        if (os_type == os_windows)
        {
            switch (global.displayMode)
            {
                case "windowed":
                    global.displayMode = "borderless";
                    break;
                
                case "borderless":
                    global.displayMode = "fullscreenBorderless";
                    break;
                
                case "fullscreenBorderless":
                    global.displayMode = "fullscreenExclusive";
                    break;
                
                case "fullscreenExclusive":
                    global.displayMode = "windowed";
                    break;
            }
        }
        else
        {
            switch (global.displayMode)
            {
                case "windowed":
                    global.displayMode = "fullscreenExclusive";
                    break;
                
                case "fullscreenExclusive":
                    global.displayMode = "windowed";
                    break;
            }
        }
        
        instance_destroy(o_windowModeName);
        
        with (scr_guiCreateSimple(global.guiBaseContainerVisible, 712, -14050, 10, 10))
        {
            name = scr_cameraDisplayModeName(global.displayMode);
            event_user(15);
        }
        
        with (o_combobox_display_mode)
            event_user(14);
        
        __show_debug_message("[CAMERA - DISPLAY] ALT + ENTER MODE UPDATE: " + string(global.displayMode));
        ini_open("settings.ini");
        ini_write_string("video", "displayMode", global.displayMode);
        ini_close();
        scr_cameraReset();
        aeUpdate = false;
    }
    
    if (alarm[10] == -1)
    {
        var _windowX = window_get_x();
        var _windowY = window_get_y();
        
        if (_windowX != windowPreviousX || _windowY != windowPreviousY)
        {
            var _displayDataNearest = scr_cameraDisplayNearest(_windowX, _windowY, window_get_width(), window_get_height());
            var _displayDataNearestString = scr_cameraDisplayDataToString(_displayDataNearest);
            
            if (global.display != _displayDataNearestString)
            {
                global.display = _displayDataNearestString;
                
                with (o_combobox_display)
                    event_user(14);
                
                scr_cameraDisplayDataUpdate();
                scr_cameraWindowDataUpdate(displayMode);
                ini_open("settings.ini");
                ini_write_string("video", "display", global.display);
                ini_close();
            }
            
            windowPreviousX = _windowX;
            windowPreviousY = _windowY;
        }
        
        alarm[10] = 15;
    }
}
