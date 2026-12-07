function scr_timeIsInPeriod(arg0, arg1, arg2, arg3)
{
    var _hours = ds_map_find_value(global.timeDataMap, "hours");
    var _minutes = ds_map_find_value(global.timeDataMap, "minutes");
    
    if (_hours == arg0)
        return _minutes >= arg1;
    
    if (_hours == arg2)
        return _minutes <= arg3;
    
    if (arg2 > arg0)
        return _hours > arg0 && _hours < arg2;
    else
        return _hours < arg2 || _hours > arg0;
}
