function ds_grid_get_ext(arg0, arg1, arg2, arg3 = -4)
{
    var _value = arg3;
    
    if (arg1 > -1 && arg2 > -1 && arg1 < ds_grid_width(arg0) && arg2 < ds_grid_height(arg0))
        _value = ds_grid_get(arg0, arg1, arg2);
    
    return _value;
}
