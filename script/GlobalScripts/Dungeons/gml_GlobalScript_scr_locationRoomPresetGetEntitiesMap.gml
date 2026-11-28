function scr_locationRoomPresetGetEntitiesMap(arg0, arg1, arg2, arg3)
{
    if (variable_global_exists("__smh_scr_locationRoomPresetGetEntitiesMap"))
    {
        if (global.__smh_scr_locationRoomPresetGetEntitiesMap)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_locationRoomPresetGetEntitiesMap", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg3 == undefined)
        arg3 = false;
    
    var _presetDataMap = scr_locationRoomPresetGet(arg0, arg1, arg2, arg3);
    var _entitiesDataMapString = "N/A";
    var _entitiesDataMap = -1;
    
    if (_presetDataMap != -1)
        _entitiesDataMapString = ds_map_find_value_ext(_presetDataMap, "entitiesDataMapString", "N/A");
    
    if (_entitiesDataMapString == "N/A")
        _entitiesDataMap = __dsDebuggerMapCreate();
    else
        _entitiesDataMap = __dsDebuggerJsonDecode(_entitiesDataMapString);
    
    return _entitiesDataMap;
}
