function scr_choose_text_between_tag(arg0, arg1, arg2 = false, arg3 = 0)
{
    var _value;
    
    if (!arg2)
    {
        var _first = ds_list_find_index(arg0, arg1) + 1;
        var _last = ds_list_find_index(arg0, arg1 + "_end") - 1;
        var _pos;
        
        if (arg3 > 0)
            _pos = (arg3 % (_last - _first)) + _first;
        else
            _pos = irandom_range(_first, _last);
        
        _value = ds_list_find_value(arg0, _pos);
    }
    else
    {
        var _first = ds_list_find_index(arg0, arg1) + 1;
        var _last = ds_list_find_index(arg0, arg1 + "_end") - 2;
        var _pos;
        
        if (arg3 > 0)
            _pos = (arg3 % (_last - _first)) + _first;
        else
            _pos = irandom_range(_first, _last);
        
        _value = ds_list_find_value(arg0, _pos);
        ds_list_delete(arg0, _pos);
        ds_list_insert(arg0, _last + 1, _value);
    }
    
    return _value ?? "N/A";
}
