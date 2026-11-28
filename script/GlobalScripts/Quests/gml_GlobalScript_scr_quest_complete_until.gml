function scr_quest_complete_until(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_quest_complete_until"))
    {
        if (global.__smh_scr_quest_complete_until)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_quest_complete_until", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _QuestId = arg0;
    var _Target = arg1;
    var _map = scr_quest_get(_QuestId);
    scr_quest_start(_QuestId);
    var _Tasks = ds_map_find_value(_map, "Tasks");
    
    if (!__is_undefined(_Tasks))
    {
        for (var i = 0; i < ds_list_size(_Tasks); i += 5)
        {
            if (ds_list_find_value(_Tasks, i) != _Target)
            {
                var _currentTargetCount = i + 2;
                var _currentTargetMax = i + 1;
                var _nextTargetValue = _currentTargetCount + 5;
                var _nextTargetDescription = i + 5 + 3;
                ds_list_replace(_Tasks, _currentTargetCount, ds_list_find_value(_Tasks, _currentTargetMax));
                
                if (ds_list_find_value(_Tasks, _nextTargetValue) == -1)
                {
                    ds_list_replace(_Tasks, _nextTargetValue, 0);
                    ds_map_set(_map, "CurrentTask", ds_list_find_value(_Tasks, i + 5));
                    ds_map_set(_map, "CurrentDescription", ds_list_find_value(_Tasks, _nextTargetDescription));
                }
            }
            else
            {
                break;
            }
        }
    }
}
