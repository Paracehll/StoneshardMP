function scr_globaltile_situations_generate_economic()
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
            {
                var _economicTiersDataMap = ds_map_find_value_ext(_mainSituationDataMap, "economicTiersDataMap", -1);
                
                if (_economicTiersDataMap == -1)
                {
                    ds_map_set(_situationsDataMap, "economicKeyNext", "N/A");
                }
                else
                {
                    var _economicChance = ds_map_find_value(_economicTiersDataMap, "chance");
                    var _economicKeysList = ds_map_find_value(_economicTiersDataMap, "economicKeysList");
                    var _economicKeysListSize = ds_list_size(_economicKeysList);
                    var _economicIndex = ds_list_find_index(_economicKeysList, ds_map_find_value(_situationsDataMap, "economicKeyNext"));
                    
                    if (_economicIndex == -1)
                        ds_map_set(_situationsDataMap, "economicKeyNext", "N/A");
                    
                    if (scr_chance_value(_economicChance))
                    {
                        if (_economicIndex < (_economicKeysListSize - 1))
                            _economicIndex++;
                        
                        ds_map_set(_situationsDataMap, "economicKeyNext", ds_list_find_value(_economicKeysList, _economicIndex));
                    }
                }
            }
        }
    }
}
