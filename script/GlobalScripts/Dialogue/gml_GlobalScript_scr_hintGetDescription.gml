function scr_hintGetDescription(arg0, arg1 = -4)
{
    var _key = arg0;
    
    if (arg1 != -4)
        _key += string(arg1);
    
    var _text = ds_map_find_value(global.hints_text, _key);
    var _finalText = "";
    
    if (__is_undefined(_text))
    {
        _finalText = "N/A";
    }
    else
    {
        var _keyDelimiterStart = "/*";
        var _keyDelimiterEnd = "*/";
        var _keyDelimitersCount = string_count(_keyDelimiterStart, _text);
        
        if (_keyDelimitersCount)
        {
            for (var _i = 0; _i < _keyDelimitersCount; _i++)
            {
                var _keyDelimiterPos = string_pos(_keyDelimiterStart, _text);
                _finalText += string_copy(_text, 1, _keyDelimiterPos - 1);
                _text = string_delete(_text, 1, _keyDelimiterPos + 1);
                _keyDelimiterPos = string_pos(_keyDelimiterEnd, _text);
                var _macroString = string_copy(_text, 1, _keyDelimiterPos - 1);
                var _macro = ds_map_find_value_ext(global.keytag_map, _macroString, -1);
                
                if (_macro == -1)
                    _finalText += ("~r~undefined[" + _macroString + "]~/~");
                else
                    _finalText += scr_colorTextStringKeys(_macro, "~lg~");
                
                _text = string_delete(_text, 1, _keyDelimiterPos + 1);
            }
            
            if (string_length(_text))
                _finalText += _text;
        }
        else
        {
            _finalText = _text;
        }
    }
    
    return _finalText;
}
