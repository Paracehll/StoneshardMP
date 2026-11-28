function scr_smokeEveryHourUpdate()
{
    if (variable_global_exists("__smh_scr_smokeEveryHourUpdate"))
    {
        if (global.__smh_scr_smokeEveryHourUpdate)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_smokeEveryHourUpdate", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (ds_map_find_value(global.smokeDataMap, "active"))
    {
        ds_map_set_post(global.smokeDataMap, "currentDuration", ds_map_find_value(global.smokeDataMap, "currentDuration") + 1);
        
        if (ds_map_find_value(global.smokeDataMap, "currentDuration") > ds_map_find_value(global.smokeDataMap, "duration"))
            scr_smokeDisable();
    }
}
