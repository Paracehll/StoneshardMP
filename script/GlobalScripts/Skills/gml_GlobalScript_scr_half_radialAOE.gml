function scr_half_radialAOE(arg0)
{
    var _array = scr_radialAOE();
    var _length = array_length(_array);
    
    if (_length <= 1)
    {
        _subarray[0] = arg0;
        return _subarray;
    }
    
    for (var i = 0; i < _length; i++)
    {
        if (_array[i] == arg0)
        {
            if (i > 0)
            {
                _subarray[0] = _array[i - 1];
                _subarray[1] = _array[i];
                
                if (i < (_length - 1))
                    _subarray[2] = _array[i + 1];
                else
                    _subarray[2] = _array[0];
            }
            else
            {
                _subarray[0] = _array[_length - 1];
                _subarray[1] = _array[i];
                
                if (i < (_length - 1))
                    _subarray[2] = _array[i + 1];
            }
            
            return _subarray;
        }
    }
    
    var _subarray;
    _subarray[0] = arg0;
    return _subarray;
}
