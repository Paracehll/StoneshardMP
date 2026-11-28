function scr_convertToNewRange(arg0, arg1, arg2, arg3, arg4)
{
    var _range = arg2 - arg1;
    var _oldRange = arg4 - arg3;
    var _newValue = arg1;
    
    if (_oldRange != 0)
        _newValue = (((arg0 - arg3) / _oldRange) * _range) + arg1;
    
    return _newValue;
}
