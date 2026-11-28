function scr_tableWriteList(arg0, arg1, arg2, arg3 = true, arg4 = true)
{
    var _startIndex = scr_tableGetTagIndex(arg1, arg2);
    var _endIndex = scr_tableGetTagIndex(arg1, arg2 + "_end", _startIndex + 1);
    
    if (_startIndex != -1 && _endIndex != -1)
    {
        if (arg3)
            __dsDebuggerListClear(arg0);
        
        ds_list_add(arg0, "N/A");
        var _i = _startIndex + 1;
        
        while (_i <= (_endIndex - 1))
        {
            var _value = string_replace_all(arg1[_i][global.language], "#", "\n");
            ds_list_add(arg0, _value);
            _i++;
        }
        
        if (arg4)
            array_delete(arg1, _startIndex, (_endIndex - _startIndex) + 1);
    }
    
    return arg0;
}
