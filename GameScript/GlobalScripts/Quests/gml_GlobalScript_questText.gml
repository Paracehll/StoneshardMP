function questText(arg0)
{
    if (variable_global_exists("__smh_questText"))
    {
        if (global.__smh_questText)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "questText", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _value = ds_map_find_value(global.quest_text, arg0);
    
    if (!__is_undefined(_value))
        return _value;
    else
        return arg0;
}
