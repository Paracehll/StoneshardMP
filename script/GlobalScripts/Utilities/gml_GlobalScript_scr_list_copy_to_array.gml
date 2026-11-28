function scr_list_copy_to_array(arg0, arg1 = [])
{
    var _listSize = ds_list_size(arg0);
    var _arrayLength = array_length(arg1);
    
    for (var _i = 0; _i < _listSize; _i++)
        arg1[_arrayLength + _i] = ds_list_find_value(arg0, _i);
    
    return arg1;
}
