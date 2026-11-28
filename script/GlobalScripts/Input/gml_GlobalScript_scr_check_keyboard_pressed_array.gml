function scr_check_keyboard_pressed_array(arg0)
{
    if (variable_global_exists("stonemod_typing"))
    {
        if (global.stonemod_typing)
            return false;
    }
    
    var _keysDataArray = array_get_ext(global.control_buttons, arg0, -1);
    var _key1Pressed = false;
    var _key2Pressed = false;
    
    if (_keysDataArray != -1)
    {
        var _key1 = _keysDataArray[0];
        var _key2 = _keysDataArray[1];
        var _keyIsMouse1 = _keysDataArray[2];
        var _keyIsMouse2 = _keysDataArray[3];
        
        if (_key1 != 999999)
            _key1Pressed = _keyIsMouse1 ? mouse_check_button_pressed(_key1) : keyboard_check_pressed(_key1);
        
        if (_key2 != 999999)
            _key2Pressed = _keyIsMouse2 ? mouse_check_button_pressed(_key2) : keyboard_check_pressed(_key2);
    }
    
    return _key1Pressed || _key2Pressed;
}
