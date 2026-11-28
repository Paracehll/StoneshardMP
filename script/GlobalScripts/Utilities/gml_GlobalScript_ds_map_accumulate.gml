function ds_map_accumulate(arg0, arg1, arg2)
{
    var _previous_value = ds_map_find_value_ext(arg0, arg1, 0);
    arg2 += _previous_value;
    ds_map_replace(arg0, arg1, arg2);
}
