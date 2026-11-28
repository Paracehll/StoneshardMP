function scr_weatherEveryHourUpdate()
{
    if (variable_global_exists("__smh_scr_weatherEveryHourUpdate"))
    {
        if (global.__smh_scr_weatherEveryHourUpdate)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_weatherEveryHourUpdate", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (!ds_map_find_value(global.weatherDataMap, "active"))
    {
        ds_map_set(global.weatherDataMap, "progress", ds_map_find_value(global.weatherDataMap, "progress") + irandom(3));
        
        if (ds_map_find_value(global.weatherDataMap, "progress") >= 100)
            scr_weatherEnable();
    }
}
