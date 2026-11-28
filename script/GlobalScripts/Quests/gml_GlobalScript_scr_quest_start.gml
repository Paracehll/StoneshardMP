function scr_quest_start(arg0)
{
    if (variable_global_exists("__smh_scr_quest_start"))
    {
        if (global.__smh_scr_quest_start)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_quest_start", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _map = scr_quest_get(arg0);
    
    if (__is_undefined(_map) || ds_map_find_value(_map, "IsStarted") || ds_map_find_value(_map, "isComplete") != 0)
        exit;
    
    ds_map_set(_map, "IsStarted", true);
    ds_map_set(_map, "StartedAtTimestamp", scr_timeGetTimestamp());
    scr_journalTaskAdd(ds_map_find_value(global.journalDataMap, "questsList"), arg0);
    scr_journalDiaryUpdate(_map, true, true);
    scr_questItemRetrievalUpdateInfo();
}
