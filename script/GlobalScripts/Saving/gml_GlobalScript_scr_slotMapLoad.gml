function scr_slotMapLoad(arg0)
{
    var _slotMap = -4;
    
    if (scr_slotExists(arg0))
    {
        var _slotDirPath = scr_slotGetPath(arg0);
        var _salt = scr_slotGetSalt(arg0);
        _slotMap = scr_dsMapLoad(_slotDirPath, "character.map", _salt, 1);
        
        if (ds_map_empty(_slotMap))
        {
            var _savesOrderList = scr_slotSavesGetOrderList(arg0);
            var _savesOrderListSize = ds_list_size(_savesOrderList);
            ds_map_set(_slotMap, "nameKey", "N/A");
            ds_map_set(_slotMap, "permadeath", -4);
            ds_map_set(_slotMap, "prologue", -4);
            ds_map_set(_slotMap, "wipeVersion", "N/A");
            ds_map_set(_slotMap, "compiler", "N/A");
            ds_map_set(_slotMap, "dateTime", -4);
            
            for (var _i = 0; _i < _savesOrderListSize; _i++)
            {
                var _saveDirName = ds_list_find_value(_savesOrderList, _i);
                var _saveMap = scr_slotSaveMapLoad(arg0, _saveDirName);
                var _nameKey = ds_map_find_value(_saveMap, "nameKey");
                var _permadeath = ds_map_find_value(_saveMap, "permadeath");
                var _prologue = ds_map_find_value(_saveMap, "prologue");
                
                if (_i == 0)
                    ds_map_set(_slotMap, "dateTime", ds_map_find_value(_saveMap, "dateTime"));
                
                if (_nameKey != "N/A" && _permadeath != -4 && _prologue != -4)
                {
                    ds_map_set(_slotMap, "nameKey", _nameKey);
                    ds_map_set(_slotMap, "permadeath", _permadeath);
                    ds_map_set(_slotMap, "prologue", _prologue);
                    ds_map_set(_slotMap, "wipeVersion", ds_map_find_value_ext(_saveMap, "wipeVersion", global.slotsWipeVersionInit));
                    ds_map_set(_slotMap, "compiler", ds_map_find_value_ext(_saveMap, "compiler", global.slotsCompilerInit));
                    break;
                }
            }
            
            scr_slotMapSave(arg0, _slotMap);
            _savesOrderList = __dsDebuggerListDestroy(_savesOrderList);
        }
    }
    
    return _slotMap;
}
