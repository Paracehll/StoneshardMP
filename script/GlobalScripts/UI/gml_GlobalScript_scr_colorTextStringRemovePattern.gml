function scr_colorTextStringRemovePattern(arg0)
{
    var _delimiter = "~";
    var _delimitersCount = string_count(_delimiter, arg0);
    
    if (_delimitersCount)
    {
        while (_delimitersCount)
        {
            var _delimiterPos = string_pos(_delimiter, arg0);
            
            if (_delimiterPos > 1)
            {
                var _stringBuffer = string_copy(arg0, 1, _delimiterPos - 1);
                arg0 = string_delete(arg0, 1, _delimiterPos);
                _delimiterPos = string_pos(_delimiter, arg0);
                arg0 = string_delete(arg0, 1, _delimiterPos);
                arg0 = _stringBuffer + arg0;
            }
            else
            {
                arg0 = string_delete(arg0, 1, 1);
                _delimiterPos = string_pos(_delimiter, arg0);
                arg0 = string_delete(arg0, 1, _delimiterPos);
            }
            
            _delimitersCount -= 2;
        }
    }
    
    return arg0;
}
