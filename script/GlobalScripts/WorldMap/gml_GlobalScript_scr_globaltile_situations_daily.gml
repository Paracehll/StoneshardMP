function scr_globaltile_situations_daily()
{
    if (variable_global_exists("__smh_scr_globaltile_situations_daily"))
    {
        if (global.__smh_scr_globaltile_situations_daily)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_globaltile_situations_daily", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (0 || global.playerGridX == -4)
        exit;
    
    var _villagesArray = scr_glmap_getLocationByClass("Village");
    var _villagesArrayLength = array_length(_villagesArray);
    
    for (var _i = 0; _i < _villagesArrayLength; _i++)
    {
        var _villageDataStruct = _villagesArray[_i];
        var _villageX = _villageDataStruct.x;
        var _villageY = _villageDataStruct.y;
        var _situationsDataMap = scr_globaltile_get("situationsDataMap", _villageX, _villageY, -1);
        
        if (_situationsDataMap != -1)
        {
            var _mainSituationDataMap = ds_map_find_value(_situationsDataMap, "mainMap");
            
            if (_mainSituationDataMap != -1)
                scr_globaltile_situation_daily(_situationsDataMap, _mainSituationDataMap, _villageX, _villageY);
            
            var _economicSituationMap = ds_map_find_value(_situationsDataMap, "economicMap");
            
            if (_economicSituationMap != -1)
                scr_globaltile_situation_daily(_situationsDataMap, _economicSituationMap, _villageX, _villageY);
        }
    }
}
