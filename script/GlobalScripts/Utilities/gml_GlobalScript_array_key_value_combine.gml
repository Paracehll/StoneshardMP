function array_key_value_combine(arg0, arg1)
{
    var _baseArrayLength = array_length(arg0);
    var _combinationArrayLength = array_length(arg1);
    
    for (var _i = 0; _i < _combinationArrayLength; _i += 2)
    {
        var _key = arg1[_i];
        var _value = arg1[_i + 1];
        var _index = scr_array_get_index(arg0, _key);
        
        if (_index == -1)
            array_push(arg0, _key, _value);
        else
            arg0[_index + 1] += _value;
    }
    
    return arg0;
}
