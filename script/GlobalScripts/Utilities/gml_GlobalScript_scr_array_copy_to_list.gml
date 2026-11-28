function scr_array_copy_to_list(arg0, arg1 = -1)
{
    if (arg1 == -1)
        arg1 = __dsDebuggerListCreate();
    
    var _arrayLength = array_length(arg0);
    
    for (var _i = 0; _i < _arrayLength; _i++)
        ds_list_add(arg1, arg0[_i]);
    
    return arg1;
}
