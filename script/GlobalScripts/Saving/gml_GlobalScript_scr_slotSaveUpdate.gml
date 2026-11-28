function scr_slotSaveUpdate(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_slotSaveUpdate"))
    {
        if (global.__smh_scr_slotSaveUpdate)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_slotSaveUpdate", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _saveDirPath = scr_slotSaveGetPath(arg0, arg1);
    var _saveMap = __dsDebuggerMapCreate();
    ds_map_set(_saveMap, "valid", true);
    ds_map_set(_saveMap, "avatar", ds_map_find_value(global.characterDataMap, "avatar"));
    ds_map_set(_saveMap, "nameKey", ds_map_find_value(global.characterDataMap, "nameKey"));
    ds_map_set(_saveMap, "locationTitleKey", ds_map_find_value(global.characterDataMap, "locationTitleKey"));
    ds_map_set(_saveMap, "prologue", ds_map_find_value(global.gameDataMap, "prologue"));
    ds_map_set(_saveMap, "permadeath", ds_map_find_value(global.gameDataMap, "permadeath"));
    ds_map_set(_saveMap, "wipeVersion", ds_map_find_value(global.gameDataMap, "wipeVersion"));
    ds_map_set(_saveMap, "compiler", ds_map_find_value(global.gameDataMap, "compiler"));
    ds_map_set(_saveMap, "dateTime", ds_map_find_value(global.gameDataMap, "dateTime"));
    scr_slotSaveMapSave(arg0, arg1, _saveMap);
    scr_slotSaveDataMapSave(arg0, arg1, global.saveDataMap);
    scr_slotSaveScreenshotSave(arg0, arg1);
    _saveMap = __dsDebuggerMapDestroy(_saveMap);
}
