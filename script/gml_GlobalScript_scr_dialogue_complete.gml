function scr_dialogue_complete(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_dialogue_complete"))
    {
        if (global.__smh_scr_dialogue_complete)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_dialogue_complete", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = undefined;
    
    var _dialogue_data = ds_map_find_value(global.characterDataMap, "Dialogue_Complete");
    
    if (__is_undefined(_dialogue_data))
        return false;
    
    var _dialogue_complete = ds_map_find_value(_dialogue_data, arg0);
    
    if (arg1 == undefined)
    {
        if (__is_undefined(ds_map_find_value(_dialogue_data, arg0)) || !_dialogue_complete)
            return false;
        
        return true;
    }
    
    ds_map_replace(_dialogue_data, arg0, arg1);
}

function scr_dialogue_uncomplete()
{
    var _key = argument[0];
    var _dialogue_data = ds_map_find_value(global.characterDataMap, "Dialogue_Complete");
    
    if (__is_undefined(_dialogue_data))
        return false;
    
    var _dialogue_complete = ds_map_find_value(_dialogue_data, _key);
    
    if (argument_count == 1)
    {
        if (__is_undefined(ds_map_find_value(_dialogue_data, _key)) || !ds_map_find_value(_dialogue_data, _key))
            return true;
        else
            return false;
    }
}
