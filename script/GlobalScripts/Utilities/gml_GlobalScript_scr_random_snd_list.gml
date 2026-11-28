function scr_random_snd_list(arg0)
{
    var _size = ds_list_size(arg0);
    
    if (_size == 0)
        return -4;
    
    if (_size == 1)
        return ds_list_find_value(arg0, 0);
    
    var _num = irandom(_size - 2);
    var _value = ds_list_find_value(arg0, _num);
    
    while (_value == -4)
    {
        _num = irandom(_size - 2);
        _value = ds_list_find_value(arg0, _num);
    }
    
    ds_list_replace(arg0, _num, ds_list_find_value(arg0, _size - 1));
    ds_list_replace(arg0, _size - 1, _value);
    return _value;
}
