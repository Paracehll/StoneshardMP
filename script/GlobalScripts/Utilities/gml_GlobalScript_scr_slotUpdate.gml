function scr_slotUpdate(arg0)
{
    if (variable_global_exists("__smh_scr_slotUpdate"))
    {
        if (global.__smh_scr_slotUpdate)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_slotUpdate", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _slotDirName = "N/A";
    var _saveDirName = "N/A";
    var _slotMap = __dsDebuggerMapCreate();
    
    if (ds_map_find_value(global.slotsMap, "lastCharacter") == "N/A")
        _slotDirName = scr_slotGetFreeDirName();
    else
        _slotDirName = ds_map_find_value(global.slotsMap, "lastCharacter");
    
    ds_map_set(global.gameDataMap, "dateTime", date_current_datetime());
    ds_map_set(_slotMap, "nameKey", ds_map_find_value(global.characterDataMap, "nameKey"));
    ds_map_set(_slotMap, "prologue", ds_map_find_value(global.gameDataMap, "prologue"));
    ds_map_set(_slotMap, "permadeath", ds_map_find_value(global.gameDataMap, "permadeath"));
    ds_map_set(_slotMap, "wipeVersion", ds_map_find_value(global.gameDataMap, "wipeVersion"));
    ds_map_set(_slotMap, "compiler", ds_map_find_value(global.gameDataMap, "compiler"));
    ds_map_set(_slotMap, "dateTime", ds_map_find_value(global.gameDataMap, "dateTime"));
    
    if (ds_map_find_value(_slotMap, "permadeath"))
        _saveDirName = scr_slotSaveGetDirName(0, 1);
    else
        _saveDirName = scr_slotSaveGetFreeDirName(_slotDirName, arg0);
    
    scr_slotMapSave(_slotDirName, _slotMap);
    scr_slotSaveUpdate(_slotDirName, _saveDirName);
    ds_map_set(global.slotsMap, "lastCharacter", _slotDirName);
    ds_map_set(global.slotsMap, "lastSave", _saveDirName);
    scr_slotsMapSave(global.slotsMap);
    _slotMap = __dsDebuggerMapDestroy(_slotMap);
}
