function scr_quest_discard(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_quest_discard"))
    {
        if (global.__smh_scr_quest_discard)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_quest_discard", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = false;
    
    var _map = scr_quest_get(arg0);
    
    if (__is_undefined(_map))
        exit;
    
    if (!scr_quest_get_started(arg0))
        exit;
    
    var _tasks = ds_map_find_value(_map, "Tasks");
    
    if (__is_undefined(_tasks))
        exit;
    
    var _tasks_size = ds_list_size(_tasks);
    
    for (var i = 0; i < _tasks_size; i += 5)
    {
        var _value_index = i + 2;
        var _current_value = ds_list_find_value(_tasks, _value_index);
        
        if (_current_value == 0)
            ds_list_replace(_tasks, _value_index, arg1 ? -2 : -1);
    }
    
    if (arg1)
        scr_quest_set_failed(arg0);
    else
        scr_quest_set_complete(arg0);
    
    scr_quest_set_timestamp(arg0, -1);
    return true;
}
