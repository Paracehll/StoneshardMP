function scr_timeCreateTimestamp(arg0, arg1 = 0, arg2 = undefined, arg3 = undefined)
{
    if (__is_undefined(arg2))
        arg2 = ds_map_find_value(global.timeDataMap, "days");
    
    if (__is_undefined(arg3))
        arg3 = ds_map_find_value(global.timeDataMap, "months");
    
    return arg1 + (arg0 * 60) + (arg2 * 1440) + (arg3 * 43200);
}
