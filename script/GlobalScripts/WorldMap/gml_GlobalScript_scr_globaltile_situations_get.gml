function scr_globaltile_situations_get(arg0 = global.playerGridX, arg1 = global.playerGridY, arg2 = false)
{
    if (0 || global.playerGridX == -4)
        return [];
    
    var _array = [];
    var _situationsDataMap = scr_globaltile_get("situationsDataMap", arg0, arg1, -1);
    
    if (_situationsDataMap != -1)
    {
        var _mainSituationDataMap = ds_map_find_value_ext(_situationsDataMap, "mainMap", -1);
        var _economicSituationDataMap = ds_map_find_value_ext(_situationsDataMap, "economicMap", -1);
        
        if (_mainSituationDataMap != -1)
        {
            if (!arg2 || ds_map_find_value(_mainSituationDataMap, "discovered"))
                array_push(_array, ds_map_find_value(_mainSituationDataMap, "key"));
        }
        
        if (_economicSituationDataMap != -1)
        {
            if (!arg2 || ds_map_find_value(_economicSituationDataMap, "discovered"))
                array_push(_array, ds_map_find_value(_economicSituationDataMap, "key"));
        }
    }
    
    return _array;
}
