function scr_controlActionKeyUpdate(arg0, arg1, arg2)
{
    var _previonsKeyArray = global.control_buttons[arg1];
    var _previousKey = scr_controlActionKeyValidate(_previonsKeyArray[arg2]);
    var _lastMacroKey = -4;
    var _lastIndex = -4;
    var _globalKeysArrayLength = array_length(global.control_buttons);
    
    for (var _i = 0; _i < _globalKeysArrayLength; _i++)
    {
        _keyArray = global.control_buttons[_i];
        var _changed = false;
        
        for (var _j = 0; _j < 2; _j++)
        {
            var _validatedKey = scr_controlActionKeyValidate(_keyArray[_j]);
            
            if (_validatedKey == arg0)
            {
                _keyArray[_j] = 999999;
                _lastMacroKey = _i;
                _lastIndex = _j;
                _changed = true;
            }
        }
        
        if (_changed)
            global.control_buttons[_i] = _keyArray;
    }
    
    var _keyArray = global.control_buttons[arg1];
    
    if (_lastMacroKey != -4 && arg0 != _previousKey)
    {
        if (arg1 == _lastMacroKey)
        {
            _keyArray[_lastIndex] = _previousKey;
        }
        else
        {
            var _lastKeyArray = global.control_buttons[_lastMacroKey];
            _lastKeyArray[_lastIndex] = _previousKey;
            global.control_buttons[_lastMacroKey] = _lastKeyArray;
        }
    }
    
    _keyArray[arg2] = arg0;
    global.control_buttons[arg1] = _keyArray;
    return arg0;
}
