function scr_colorTextStringKeys(arg0, arg1 = "~w~")
{
    var _keysDataArray = array_get_ext(global.control_buttons, arg0, -1);
    var _string = "";
    
    if (_keysDataArray != -1)
    {
        var _key1 = _keysDataArray[0];
        var _key2 = _keysDataArray[1];
        
        if (_key1 != 999999)
            _string += (arg1 + scr_keycode_strings(_key1, _keysDataArray[2]) + "~/~");
        
        if (_key2 != 999999)
        {
            if (string_length(_string) > 0)
                _string += (scr_actionsLogGetSpace() + scr_colorTextGetWord("or") + scr_actionsLogGetSpace());
            
            _string += (arg1 + scr_keycode_strings(_key2, _keysDataArray[3]) + "~/~");
        }
    }
    
    return (string_length(_string) == 0) ? (arg1 + "N/A" + "~/~") : _string;
}
