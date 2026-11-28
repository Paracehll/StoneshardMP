function scr_slotDelete(arg0)
{
    if (scr_slotExists(arg0))
    {
        var _slotDirPath = scr_slotGetPath(arg0);
        
        if (os_type == os_linux)
        {
            var _savesOrderList = scr_slotSavesGetOrderList(arg0);
            var _savesOrderListSize = ds_list_size(_savesOrderList);
            
            for (var _i = 0; _i < _savesOrderListSize; _i++)
                scr_slotSaveDelete(arg0, ds_list_find_value(_savesOrderList, _i));
            
            _savesOrderList = __dsDebuggerListDestroy(_savesOrderList);
            var _slotMapPath = _slotDirPath + "character.map";
            
            if (file_exists(_slotMapPath))
                file_delete(_slotMapPath);
        }
        else
        {
            directory_destroy(_slotDirPath);
        }
    }
    
    if (ds_map_find_value(global.slotsMap, "lastCharacter") == arg0)
    {
        ds_map_set(global.slotsMap, "lastSave", "N/A");
        scr_slotsMapSave(global.slotsMap);
    }
}
