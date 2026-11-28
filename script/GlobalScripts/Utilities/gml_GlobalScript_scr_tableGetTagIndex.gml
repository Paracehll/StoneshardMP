function scr_tableGetTagIndex(arg0, arg1, arg2 = 0)
{
    var _index = -1;
    
    if (arg2 >= 0)
    {
        var _arrayHeight = array_length(arg0);
        
        for (var _i = arg2; _i < _arrayHeight; _i++)
        {
            if (arg0[_i][1] == arg1)
            {
                _index = _i;
                break;
            }
        }
    }
    
    return _index;
}
