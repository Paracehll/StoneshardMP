function scr_stringTransformFirst(arg0, arg1 = false)
{
    var _stringLength = string_length(arg0);
    
    if (_stringLength > 0)
    {
        var _firstChar = string_char_at(arg0, 1);
        
        if (global.language == 2)
        {
            var _firstCharNew = arg1 ? string_upper(_firstChar) : string_lower(_firstChar);
            arg0 = string_replace(arg0, _firstChar, _firstCharNew);
        }
        else
        {
            var _charUnicode = ord(_firstChar);
            var _charUnicodeNew = scr_charReplaceUnicode(_charUnicode, arg1);
            
            if (_charUnicode != _charUnicodeNew)
                arg0 = string_replace(arg0, _firstChar, chr(_charUnicodeNew));
        }
    }
    
    return arg0;
}
