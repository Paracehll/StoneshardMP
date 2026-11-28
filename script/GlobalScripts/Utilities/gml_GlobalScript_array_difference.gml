function array_difference(arg0, arg1)
{
    var _baseArrayLength = array_length(arg0);
    var _comparisonArrayLength = array_length(arg1);
    var _array = [];
    
    for (var _i = 0; _i < _comparisonArrayLength; _i++)
    {
        var _value = arg1[_i];
        var _found = false;
        
        for (var _j = 0; _j < _baseArrayLength; _j++)
        {
            if (_value == arg0[_j])
            {
                _found = true;
                break;
            }
        }
        
        if (!_found)
            array_push(_array, _value);
    }
    
    return _array;
}
