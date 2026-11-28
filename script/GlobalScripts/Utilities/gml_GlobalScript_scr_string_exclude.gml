function scr_string_exclude(arg0, arg1)
{
    var _length = string_length(arg1);
    
    while (true)
    {
        var _pos = string_pos(arg1, arg0);
        
        if (_pos == 0)
            break;
        
        var _left = string_copy(arg0, 1, _pos - 1);
        var _right = string_copy(arg0, _pos + _length, string_length(arg0) - _length);
        arg0 = _left + _right;
    }
    
    return arg0;
}
