function scr_globaltile_situations_discover(arg0, arg1)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _situationsDataMap = scr_globaltile_get("situationsDataMap", arg0, arg1, -1);
    
    if (_situationsDataMap != -1)
    {
        var _mainSituationDataMap = ds_map_find_value(_situationsDataMap, "mainMap");
        
        if (_mainSituationDataMap != -1)
            ds_map_set(_mainSituationDataMap, "discovered", true);
        
        var _economicSituationDataMap = ds_map_find_value(_situationsDataMap, "economicMap");
        
        if (_economicSituationDataMap != -1)
            ds_map_set(_economicSituationDataMap, "discovered", true);
    }
}
