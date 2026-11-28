function scr_check_keyboard_array(arg0)
{
    if (variable_global_exists("stonemod_typing"))
    {
        if (global.stonemod_typing)
            return false;
    }
    
    var _keysDataArray = array_get_ext(global.control_buttons, arg0, -1);
    var _key1Check = false;
    var _key2Check = false;
    
    if (_keysDataArray != -1)
    {
        var _key1 = _keysDataArray[0];
        var _key2 = _keysDataArray[1];
        var _keyIsMouse1 = _keysDataArray[2];
        var _keyIsMouse2 = _keysDataArray[3];
        
        if (_key1 != 999999)
            _key1Check = _keyIsMouse1 ? mouse_check_button(_key1) : keyboard_check(_key1);
        
        if (_key2 != 999999)
            _key2Check = _keyIsMouse2 ? mouse_check_button(_key2) : keyboard_check(_key2);
    }
    
    return _key1Check || _key2Check;
}
