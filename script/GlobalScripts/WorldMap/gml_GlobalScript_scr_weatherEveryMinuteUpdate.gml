function scr_weatherEveryMinuteUpdate()
{
    if (variable_global_exists("__smh_scr_weatherEveryMinuteUpdate"))
    {
        if (global.__smh_scr_weatherEveryMinuteUpdate)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_weatherEveryMinuteUpdate", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (ds_map_find_value(global.weatherDataMap, "active"))
    {
        ds_map_set_post(global.weatherDataMap, "currentDuration", ds_map_find_value(global.weatherDataMap, "currentDuration") + 1);
        ds_map_set(global.weatherDataMap, "phase", ceil(ds_map_find_value(global.weatherDataMap, "currentDuration") / ds_map_find_value(global.weatherDataMap, "durationPhase")));
        ds_map_set(global.weatherDataMap, "phaseProgress", (ds_map_find_value(global.weatherDataMap, "currentDuration") / ds_map_find_value(global.weatherDataMap, "durationPhase")) - (ds_map_find_value(global.weatherDataMap, "phase") - 1));
        
        if (ds_map_find_value(global.weatherDataMap, "currentDuration") > ds_map_find_value(global.weatherDataMap, "duration"))
            scr_weatherDisable();
    }
}
