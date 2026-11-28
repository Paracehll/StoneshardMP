function array_partition(arg0, arg1, arg2)
{
    var _array = arg0;
    var _start = arg1;
    var _end = arg2;
    var _marker = _start;
    
    for (var i = _start; i < _end; i++)
    {
        if (_array[i] < _array[_end])
        {
            _temp = array_get(_array, _marker);
            array_set(_array, _marker, array_get(_array, i));
            array_set(_array, i, _temp);
            _marker += 1;
        }
    }
    
    var _temp = array_get(_array, _marker);
    array_set(_array, _marker, array_get(_array, _end));
    array_set(_array, _end, _temp);
    return _marker;
}
