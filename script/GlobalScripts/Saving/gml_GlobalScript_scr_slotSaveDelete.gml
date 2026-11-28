function scr_slotSaveDelete(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_slotSaveDelete"))
    {
        if (global.__smh_scr_slotSaveDelete)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_slotSaveDelete", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (scr_slotSaveExists(arg0, arg1))
    {
        var _saveDirPath = scr_slotSaveGetPath(arg0, arg1);
        
        if (os_type == os_linux)
        {
            var _saveMapPath = _saveDirPath + "save.map";
            var _saveDataPath = _saveDirPath + "data.sav";
            var _savePreviewPath = _saveDirPath + "preview.png";
            
            if (file_exists(_saveMapPath))
                file_delete(_saveMapPath);
            
            if (file_exists(_saveDataPath))
                file_delete(_saveDataPath);
            
            if (file_exists(_savePreviewPath))
                file_delete(_savePreviewPath);
        }
        else
        {
            directory_destroy(_saveDirPath);
        }
    }
    
    if (ds_map_find_value(global.slotsMap, "lastCharacter") == arg0 && ds_map_find_value(global.slotsMap, "lastSave") == arg1)
    {
        ds_map_set(global.slotsMap, "lastSave", "N/A");
        scr_slotsMapSave(global.slotsMap);
    }
}
