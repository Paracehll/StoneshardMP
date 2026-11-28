function scr_quest_dismiss_incomplete(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_quest_dismiss_incomplete"))
    {
        if (global.__smh_scr_quest_dismiss_incomplete)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_quest_dismiss_incomplete", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg2 == undefined)
        arg2 = false;
    
    if (scr_quest_get_progress(arg0, arg1) == 0)
    {
        scr_quest_set_progress(arg0, arg1, arg2 ? -2 : -1);
        scr_journalDiaryUpdate(ds_map_find_value(global.questsDataMap, arg0), true);
    }
}
