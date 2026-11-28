function scr_quest_set_progress(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_quest_set_progress"))
    {
        if (global.__smh_scr_quest_set_progress)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_quest_set_progress", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _map = scr_quest_get(arg0);
    
    if (__is_undefined(_map))
        return false;
    
    var _Tasks = ds_map_find_value(_map, "Tasks");
    
    if (__is_undefined(_Tasks))
        exit;
    
    scr_quest_start(arg0);
    var _tasks_size = ds_list_size(_Tasks);
    
    for (var i = 0; i < _tasks_size; i += 5)
    {
        var _currentTargetCount = i + 2;
        var _currentTargetMax = i + 1;
        var _currentTargetDescription = i + 3;
        var _nextTargetValue = _currentTargetCount + 5;
        var _nextTargetDescription = i + 5 + 3;
        
        if (ds_list_find_value(_Tasks, i) == arg1)
        {
            var _current_value = ds_list_find_value(_Tasks, _currentTargetCount);
            
            if (_current_value != arg2)
            {
                ds_list_replace(_Tasks, _currentTargetCount, arg2);
                ds_map_set(_map, "CurrentTask", ds_list_find_value(_Tasks, i));
                ds_map_set(_map, "CurrentDescription", ds_list_find_value(_Tasks, _currentTargetDescription));
                
                if (arg2 == -1 || arg2 == -2)
                    scr_journalDiaryUpdate(ds_map_find_value(global.questsDataMap, arg0), true, false);
            }
        }
    }
    
    return true;
}
