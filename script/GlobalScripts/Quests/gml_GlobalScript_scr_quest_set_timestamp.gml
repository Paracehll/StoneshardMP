function scr_quest_set_timestamp(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_quest_set_timestamp"))
    {
        if (global.__smh_scr_quest_set_timestamp)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_quest_set_timestamp", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _quest = scr_quest_get(arg0);
    ds_map_set(_quest, "currentTimestamp", arg1);
}
