function scr_quest_set_complete(arg0)
{
    if (variable_global_exists("__smh_scr_quest_set_complete"))
    {
        if (global.__smh_scr_quest_set_complete)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_quest_set_complete", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _map = scr_quest_get(arg0);
    
    if (__is_undefined(_map) || !ds_map_find_value(_map, "IsStarted"))
        exit;
    
    if (ds_map_find_value(_map, "isComplete") != 1)
    {
        ds_map_set(_map, "isComplete", 1);
        ds_map_set(_map, "CompletedAtTimestamp", scr_timeGetTimestamp());
        
        if (scr_journalTaskExists(ds_map_find_value(global.journalDataMap, "tasksFailedList"), arg0) != -1)
        {
            scr_journalTaskDelete(ds_map_find_value(global.journalDataMap, "tasksFailedList"), arg0);
            scr_characterStatsUpdateAdd("questsFailed", -1);
        }
        
        scr_journalTaskDelete(ds_map_find_value(global.journalDataMap, "questsList"), arg0);
        scr_journalTaskAdd(ds_map_find_value(global.journalDataMap, "tasksCompletedList"), arg0);
        scr_characterStatsUpdateAdd("questsCompleted", 1);
    }
}
