function scr_dungeonGetNodeByName(arg0, arg1)
{
    var _result = ds_map_find_value(arg0, arg1);
    return __is_undefined(_result) ? -4 : _result;
}
