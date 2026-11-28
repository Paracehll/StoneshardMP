function scr_slotDatesNamesSort(arg0)
{
    static _compareFunction = function(arg0, arg1)
    {
        var _date1 = arg0[0];
        var _date2 = arg1[0];
        var _result = 0;
        
        if (_date1 != -4 && _date2 == -4)
            _result = -1;
        else if (_date1 == -4 && _date2 != -4)
            _result = 1;
        else if (_date1 != -4 && _date2 != -4)
            _result = date_compare_datetime(_date2, _date1);
        
        return _result;
    };
    
    if (is_array(arg0))
        array_sort(arg0, _compareFunction);
    
    return arg0;
}
