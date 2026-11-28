function scr_globaltile_situations_connection_break(arg0)
{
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
                scr_settlementSituationConnectionBreak(_mainSituationDataMap, arg0);
            
            var _economicSituationDataMap = ds_map_find_value(_situationsDataMap, "economicMap");
            
            if (_economicSituationDataMap != -1)
                scr_settlementSituationConnectionBreak(_economicSituationDataMap, arg0);
            
            var _queueSituationsList = ds_map_find_value(_situationsDataMap, "queueList");
            var _queueSituationsListSize = ds_list_size(_queueSituationsList);
            
            for (var _j = 0; _j < _queueSituationsListSize; _j++)
                scr_settlementSituationConnectionBreak(ds_list_find_value(_queueSituationsList, _j), arg0);
        }
    }
}
