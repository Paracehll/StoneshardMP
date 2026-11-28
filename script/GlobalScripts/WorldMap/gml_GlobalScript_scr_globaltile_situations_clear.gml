function scr_globaltile_situations_clear(arg0 = global.playerGridX, arg1 = global.playerGridY, arg2 = true)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _situationsDataMap = scr_globaltile_get("situationsDataMap", arg0, arg1, -1, global.globaltile_lookup_save);
    
    if (_situationsDataMap != -1)
    {
        var _mainSituationDataMap = ds_map_find_value(_situationsDataMap, "mainMap");
        
        if (_mainSituationDataMap != -1)
        {
            scr_settlementSituationTimerUnset(_mainSituationDataMap);
            scr_settlementSituationConnectionUnset(_mainSituationDataMap);
        }
        
        var _economicSituationMap = ds_map_find_value(_situationsDataMap, "economicMap");
        
        if (_economicSituationMap != -1)
        {
            scr_settlementSituationTimerUnset(_economicSituationMap);
            scr_settlementSituationConnectionUnset(_economicSituationMap);
        }
        
        if (arg2)
            scr_globaltile_situations_queue_clear(arg0, arg1);
    }
}
