function scr_quest_set_field(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_quest_set_field"))
    {
        if (global.__smh_scr_quest_set_field)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_quest_set_field", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _QuestId = arg0;
    var _map = scr_quest_get(_QuestId);
    
    if (__is_undefined(_map))
        exit;
    
    ds_map_replace(_map, arg1, arg2);
}
