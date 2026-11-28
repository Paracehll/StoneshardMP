function scr_get_gain_from_time(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var ambience_gain = 0;
    
    if (ds_map_find_value(global.timeDataMap, "hours") >= arg0 && ds_map_find_value(global.timeDataMap, "hours") < arg1)
    {
        if (ds_map_find_value(global.timeDataMap, "hours") >= arg2 && ds_map_find_value(global.timeDataMap, "hours") <= arg3)
            ambience_gain = global.gain_ambience;
        else if (ds_map_find_value(global.timeDataMap, "hours") <= arg2)
            ambience_gain = (ds_map_find_value(global.timeDataMap, "hours") / 4) - arg4;
        else
            ambience_gain = 1 - ((ds_map_find_value(global.timeDataMap, "hours") / 4) - arg5);
    }
    else
    {
        ambience_gain = 0;
    }
    
    return ambience_gain;
}
