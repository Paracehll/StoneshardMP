function scr_stringTransform(arg0, arg1 = false)
{
    if (global.language == 2)
    {
        arg0 = arg1 ? string_upper(arg0) : string_lower(arg0);
    }
    else
    {
        var _stringLength = string_length(arg0);
        
        for (var _i = 1; _i <= _stringLength; _i++)
        {
            var _char = string_char_at(arg0, _i);
            var _charUnicode = ord(_char);
            var _charUnicodeNew = scr_charReplaceUnicode(_charUnicode, arg1);
            
            if (_charUnicode != _charUnicodeNew)
                arg0 = string_replace(arg0, _char, chr(_charUnicodeNew));
        }
    }
    
    return arg0;
}
