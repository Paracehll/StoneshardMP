function scr_globalFraction(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_globalFraction"))
    {
        if (global.__smh_scr_globalFraction)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_globalFraction", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg2 == undefined)
        arg2 = undefined;
    
    if (0 || global.playerGridX == -4)
        return -4;
    
    var _fractMap = global.fractionsDataMap;
    
    if (arg0 == -4 || __is_undefined(arg0))
        return -4;
    
    if (__is_undefined(_fractMap))
        return -4;
    
    if (!__is_undefined(arg2))
    {
        _map = ds_map_find_value(_fractMap, arg0);
        
        if (!__is_undefined(_map))
            ds_map_replace(_map, arg1, arg2);
    }
    
    var _map = ds_map_find_value(_fractMap, arg0);
    
    if (__is_undefined(_map))
        return -4;
    
    return ds_map_find_value(_map, arg1);
}
