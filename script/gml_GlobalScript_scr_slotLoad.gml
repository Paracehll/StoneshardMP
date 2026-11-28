function scr_slotLoad(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_slotLoad"))
    {
        if (global.__smh_scr_slotLoad)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_slotLoad", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    global.saveDataMap = scr_slotSaveDataMapLoad(arg0, arg1);
    
    if (global.saveDataMap != -4)
    {
        if (ds_map_empty(global.saveDataMap))
            global.saveDataMap = __dsDebuggerMapDestroy(global.saveDataMap);
    }
    
    if (global.saveDataMap == -4)
    {
        var _saveMap = scr_slotSaveMapLoad(arg0, arg1);
        
        if (_saveMap != -4)
        {
            ds_map_set(_saveMap, "valid", false);
            scr_slotSaveMapSave(arg0, arg1, _saveMap);
            _saveMap = __dsDebuggerMapDestroy(_saveMap);
        }
    }
    else
    {
        var _saveType = scr_slotSaveGetType(arg1);
        ds_map_set(global.slotsMap, "lastCharacter", arg0);
        ds_map_set(global.slotsMap, "lastSave", arg1);
        
        if (_saveType == 2)
        {
            scr_slotSaveDelete(arg0, arg1);
            var _slotSavesOrderList = scr_slotSavesGetOrderList(arg0);
            var _slotSavesOrderListSize = ds_list_size(_slotSavesOrderList);
            
            if (!_slotSavesOrderListSize)
                scr_slotDelete(arg0);
            
            _slotSavesOrderList = __dsDebuggerListDestroy(_slotSavesOrderList);
        }
        else
        {
            scr_slotsMapSave(global.slotsMap);
        }
    }
}
