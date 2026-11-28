function scr_timeUpdate(arg0, arg1, arg2, arg3, arg4)
{
    if (variable_global_exists("__smh_scr_timeUpdate"))
    {
        if (global.__smh_scr_timeUpdate)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_timeUpdate", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg0 == undefined)
        arg0 = 0;
    
    if (arg1 == undefined)
        arg1 = 0;
    
    if (arg2 == undefined)
        arg2 = 0;
    
    if (arg3 == undefined)
        arg3 = 0;
    
    if (arg4 == undefined)
        arg4 = 0;
    
    var _secondsMinutes = 0;
    var _minutesPassed = 0;
    
    if (arg0)
    {
        var _currentSeconds = ds_map_find_value(global.timeDataMap, "seconds") + arg0;
        _secondsMinutes = _currentSeconds div 60;
        ds_map_set(global.timeDataMap, "seconds", _currentSeconds - (_secondsMinutes * 60));
    }
    
    _minutesPassed = (_secondsMinutes + arg1 + (arg2 * 60) + (arg3 * 1440) + (arg4 * 43200)) * global.timeScale;
    scr_timePartsUpdate(_minutesPassed);
}
