function string_split_custom(arg0, arg1 = " ", arg2 = false, arg3 = false)
{
    var _array = [];
    var _delimitersCount = string_count(arg1, arg0);
    
    if (_delimitersCount)
    {
        var _delimiterLength = string_length(arg1);
        var _stringOffset = 1;
        
        repeat (_delimitersCount)
        {
            var _delimiterPos = string_pos_ext(arg1, arg0, _stringOffset - 1);
            var _stringPartLength = _delimiterPos - _stringOffset;
            
            if (_stringPartLength > 0)
                array_push(_array, string_copy(arg0, _stringOffset, _stringPartLength));
            else if (arg3)
                array_push(_array, "");
            
            _stringOffset = _delimiterPos + _delimiterLength;
            
            if (arg2)
                array_push(_array, arg1);
        }
        
        var _stringLength = string_length(arg0);
        
        if ((_stringOffset - 1) < _stringLength)
            array_push(_array, string_copy(arg0, _stringOffset, _stringLength - (_stringOffset - 1)));
        else if (arg3)
            array_push(_array, "");
    }
    else
    {
        array_push(_array, arg0);
    }
    
    return _array;
}
