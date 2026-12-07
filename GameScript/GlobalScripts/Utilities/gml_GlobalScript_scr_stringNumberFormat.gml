function scr_stringNumberFormat(arg0)
{
    var _stringNumber = string(arg0);
    
    if (string_count(".", _stringNumber) > 0)
    {
        var _stringLength = string_length(_stringNumber);
        var _i;
        
        for (_i = _stringLength; _i >= 1; _i--)
        {
            if (string_char_at(_stringNumber, _i) != "0")
                break;
        }
        
        if (string_char_at(_stringNumber, _i) == ".")
            _i--;
        
        _stringNumber = string_copy(_stringNumber, 1, _i);
    }
    
    return _stringNumber;
}
