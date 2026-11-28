function string_to_real(arg0, arg1 = 0, arg2 = false)
{
    if (is_real(arg0))
        return arg0;
    
    if (is_string(arg0))
    {
        var _stringLength = string_length(arg0);
        var _stringNumber = "";
        var _digits = 0;
        var _minus = false;
        var _dot = false;
        
        for (var _i = 1; _i <= _stringLength; _i++)
        {
            var _char = string_char_at(arg0, _i);
            var _charUnicode = ord(_char);
            
            if (_charUnicode == 45)
            {
                if (!_minus && !_digits)
                {
                    _stringNumber += _char;
                    _minus = true;
                }
            }
            else if (_charUnicode == 46)
            {
                if (!_dot && _digits)
                {
                    _stringNumber += _char;
                    _dot = true;
                }
            }
            else if (_charUnicode >= 48 && _charUnicode <= 57)
            {
                _stringNumber += _char;
                _digits++;
            }
            else if (arg2)
            {
                _stringNumber = "";
                _digits = 0;
                break;
            }
        }
        
        if (_digits > 0)
            return real(_stringNumber);
    }
    
    return arg1;
}
