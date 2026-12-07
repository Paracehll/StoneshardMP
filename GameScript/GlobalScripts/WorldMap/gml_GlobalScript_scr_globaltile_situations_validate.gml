function scr_globaltile_situations_validate(arg0 = -1, arg1 = -1)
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
            var _isPlayerExists = arg0 == _villageX && arg1 == _villageY;
            var _mainSituationDataMap = ds_map_find_value_ext(_situationsDataMap, "mainMap", -1);
            var _economicSituationDataMap = ds_map_find_value_ext(_situationsDataMap, "economicMap", -1);
            
            if (!_isPlayerExists)
            {
                if (_mainSituationDataMap != -1)
                {
                    var _connectionPassed = !scr_settlementSituationConnectionExists(_mainSituationDataMap) ? true : scr_settlementSituationConnectionPassed(_mainSituationDataMap);
                    var _timerPassed = !scr_settlementSituationTimerExists(_mainSituationDataMap) ? true : scr_settlementSituationTimerPassed(_mainSituationDataMap);
                    
                    if (_connectionPassed && _timerPassed)
                    {
                        scr_globaltile_situation_end(_situationsDataMap, _mainSituationDataMap, _villageX, _villageY);
                        _mainSituationDataMap = __dsDebuggerMapDestroy(_mainSituationDataMap);
                        ds_map_replace(_situationsDataMap, "mainMap", -1);
                        _mainSituationDataMap = -1;
                        
                        if (_economicSituationDataMap != -1)
                            ds_map_set(_economicSituationDataMap, "discovered", false);
                    }
                }
            }
            
            var _situationsQueueList = ds_map_find_value(_situationsDataMap, "queueList");
            var _situationsQueueListSize = ds_list_size(_situationsQueueList);
            var _queueIndex = 0;
            
            repeat (_situationsQueueListSize)
            {
                var _situationQueueDataMap = ds_list_find_value(_situationsQueueList, _queueIndex);
                
                if (scr_settlementSituationConnectionExists(_situationQueueDataMap) && scr_settlementSituationConnectionPassed(_situationQueueDataMap))
                {
                    _situationQueueDataMap = __dsDebuggerMapDestroy(_situationQueueDataMap);
                    ds_list_delete(_situationsQueueList, _queueIndex);
                }
                else
                {
                    _queueIndex++;
                }
            }
            
            _situationsQueueListSize = ds_list_size(_situationsQueueList);
            
            if (!_isPlayerExists)
            {
                if (_mainSituationDataMap == -1 && _situationsQueueListSize > 0)
                {
                    _mainSituationDataMap = ds_list_find_value(_situationsQueueList, 0);
                    ds_map_replace_map(_situationsDataMap, "mainMap", _mainSituationDataMap);
                    ds_list_delete(_situationsQueueList, 0);
                    scr_globaltile_situation_begin(_situationsDataMap, _mainSituationDataMap, _villageX, _villageY);
                    _situationsQueueListSize--;
                }
            }
            
            if (!_isPlayerExists)
            {
                if (_mainSituationDataMap != -1)
                {
                    var _economicTiersDataMap = ds_map_find_value_ext(_mainSituationDataMap, "economicTiersDataMap", -1);
                    
                    if (_economicTiersDataMap == -1 || ds_list_find_index(ds_map_find_value(_economicTiersDataMap, "economicKeysList"), ds_map_find_value(_situationsDataMap, "economicKeyNext")) == -1)
                        ds_map_set(_situationsDataMap, "economicKeyNext", "N/A");
                }
                else
                {
                    ds_map_set(_situationsDataMap, "economicKeyNext", "N/A");
                }
                
                var _economicSituationKeyPrevious = (_economicSituationDataMap == -1) ? "N/A" : ds_map_find_value(_economicSituationDataMap, "key");
                var _economicSituationKeyNext = ds_map_find_value(_situationsDataMap, "economicKeyNext");
                
                if (_economicSituationKeyPrevious != _economicSituationKeyNext)
                {
                    if (_economicSituationDataMap != -1)
                    {
                        scr_globaltile_situation_end(_situationsDataMap, _economicSituationDataMap, _villageX, _villageY);
                        _economicSituationDataMap = __dsDebuggerMapDestroy(_economicSituationDataMap);
                        ds_map_replace(_situationsDataMap, "economicMap", -1);
                        _economicSituationDataMap = -1;
                    }
                    
                    if (_economicSituationKeyNext != "N/A")
                    {
                        _economicSituationDataMap = scr_settlementSituationCreate(_economicSituationKeyNext);
                        scr_globaltile_situation_begin(_situationsDataMap, _economicSituationDataMap, _villageX, _villageY);
                        ds_map_replace_map(_situationsDataMap, "economicMap", _economicSituationDataMap);
                    }
                }
            }
            
            if (_mainSituationDataMap == -1 && _economicSituationDataMap == -1 && _situationsQueueListSize == 0)
                scr_globaltile_delete_map("situationsDataMap", _villageX, _villageY, 0);
            
            scr_globaltile_modifiers_update(_villageX, _villageY);
        }
    }
}
