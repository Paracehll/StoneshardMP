function scr_array_get_index(arg0, arg1)
{
    var _arrayLength = array_length(arg0);
    
    for (var _i = 0; _i < _arrayLength; _i++)
    {
        if (arg0[_i] == arg1)
            return _i;
    }
    
    return -1;
}
