function scr_slotSaveMapLoad(arg0, arg1)
{
    var _saveMap = -4;
    
    if (scr_slotSaveExists(arg0, arg1))
    {
        var _saveDirPath = scr_slotSaveGetPath(arg0, arg1);
        var _salt = scr_slotSaveGetSalt(arg0, arg1);
        _saveMap = scr_dsMapLoad(_saveDirPath, "save.map", _salt, 1);
        
        if (ds_map_empty(_saveMap))
        {
            __show_debug_message("SAVE MAP RESTORE (" + _saveDirPath + ")");
            var _saveDataMap = scr_slotSaveDataMapLoad(arg0, arg1);
            
            if (_saveDataMap == -4 || ds_map_empty(_saveDataMap))
            {
                ds_map_set(_saveMap, "valid", false);
                ds_map_set(_saveMap, "avatar", sprite_get_name(s_Default));
                ds_map_set(_saveMap, "nameKey", "N/A");
                ds_map_set(_saveMap, "locationTitleKey", "N/A");
                ds_map_set(_saveMap, "permadeath", -4);
                ds_map_set(_saveMap, "prologue", -4);
                ds_map_set(_saveMap, "wipeVersion", "N/A");
                ds_map_set(_saveMap, "compiler", "N/A");
                ds_map_set(_saveMap, "dateTime", -4);
            }
            else
            {
                var _characterMap = ds_map_find_value(_saveDataMap, "characterDataMap");
                var _gameDataMap = ds_map_find_value(_saveDataMap, "gameDataMap");
                ds_map_set(_saveMap, "valid", true);
                ds_map_set(_saveMap, "avatar", ds_map_find_value(_characterMap, "avatar"));
                ds_map_set(_saveMap, "nameKey", ds_map_find_value(_characterMap, "nameKey"));
                ds_map_set(_saveMap, "locationTitleKey", ds_map_find_value(_characterMap, "locationTitleKey"));
                ds_map_set(_saveMap, "permadeath", ds_map_find_value(_gameDataMap, "permadeath"));
                ds_map_set(_saveMap, "prologue", ds_map_find_value(_gameDataMap, "prologue"));
                ds_map_set(_saveMap, "wipeVersion", ds_map_find_value_ext(_gameDataMap, "wipeVersion", global.slotsWipeVersionInit));
                ds_map_set(_saveMap, "compiler", ds_map_find_value_ext(_gameDataMap, "compiler", global.slotsCompilerInit));
                ds_map_set(_saveMap, "dateTime", ds_map_find_value_ext(_gameDataMap, "dateTime", -4));
            }
            
            scr_slotSaveMapSave(arg0, arg1, _saveMap);
            
            if (_saveDataMap != -4)
                _saveDataMap = __dsDebuggerMapDestroy(_saveDataMap);
        }
    }
    
    return _saveMap;
}
