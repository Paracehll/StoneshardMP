function scr_exception_get_string(arg0)
{
    var _output = "";
    _output += scr_exception_string_format(arg0.longMessage);
    _output += "##########################################\n";
    var _stack = arg0.stacktrace;
    var _len = array_length(_stack);
    
    for (var i = 0; i < _len; i++)
        _output += (scr_exception_string_format(_stack[i]) + "\n");
    
    return _output;
}

function scr_exception_string_format(arg0)
{
    arg0 = string_replace_all(arg0, "gml_Script_anon", "");
    arg0 = string_replace_all(arg0, "__struct__", "");
    arg0 = string_replace_all(arg0, "gml_Object", "");
    var _string_lines = string_split(arg0, "\n");
    var _string_cleaned = "";
    
    for (var i = 0; i < array_length(_string_lines); i++)
    {
        var _line = _string_lines[i];
        var _pos = string_pos(") - ", _line);
        
        if (_pos > 0)
        {
            var _before = string_copy(_line, 1, _pos + 3);
            var _after = string_copy(_line, _pos + 4, string_length(_line) - _pos - 3);
            _after = string_trim(_after);
            _line = _before + _after;
        }
        
        _string_cleaned += (_line + "\n");
    }
    
    _string_cleaned = string_copy(_string_cleaned, 1, string_length(_string_cleaned) - 1);
    return _string_cleaned;
}
