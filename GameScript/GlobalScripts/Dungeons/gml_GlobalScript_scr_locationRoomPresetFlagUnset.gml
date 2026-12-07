function scr_locationRoomPresetFlagUnset(arg0, arg1, arg2, arg3)
{
    if (variable_global_exists("__smh_scr_locationRoomPresetFlagUnset"))
    {
        if (global.__smh_scr_locationRoomPresetFlagUnset)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_locationRoomPresetFlagUnset", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _presetDataMap = scr_locationRoomPresetGet(arg0, arg1, arg2, false);
    
    if (_presetDataMap != -1)
        ds_map_set(_presetDataMap, "flags", ds_map_find_value(_presetDataMap, "flags") & ~arg3);
}
