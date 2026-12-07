function scr_locationRoomPresetFlagsReset(arg0, arg1, arg2, arg3)
{
    if (variable_global_exists("__smh_scr_locationRoomPresetFlagsReset"))
    {
        if (global.__smh_scr_locationRoomPresetFlagsReset)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_locationRoomPresetFlagsReset", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg3 == undefined)
        arg3 = false;
    
    var _presetDataMap = scr_locationRoomPresetGet(arg0, arg1, arg2, arg3);
    
    if (_presetDataMap != -1)
        ds_map_set(_presetDataMap, "flags", 0);
}
