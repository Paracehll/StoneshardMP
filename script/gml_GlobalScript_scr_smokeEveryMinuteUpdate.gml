function scr_smokeEveryMinuteUpdate()
{
    if (variable_global_exists("__smh_scr_smokeEveryMinuteUpdate"))
    {
        if (global.__smh_scr_smokeEveryMinuteUpdate)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_smokeEveryMinuteUpdate", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (!ds_map_find_value(global.smokeDataMap, "active") && !ds_map_find_value(global.weatherDataMap, "active"))
    {
        var _hours = ds_map_find_value(global.timeDataMap, "hours");
        
        if (_hours == 4)
        {
            var _minutes = ds_map_find_value(global.timeDataMap, "minutes");
            var _everyTenMinutes = _minutes == 1 || !(_minutes % 10);
            
            if (_everyTenMinutes)
            {
                if (scr_chance_value(5))
                {
                    ds_map_set(global.smokeDataMap, "active", true);
                    ds_map_set(global.smokeDataMap, "duration", irandom_range(3, 5));
                }
            }
        }
    }
}
