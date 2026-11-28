function scr_globaltile_situations_get_active_main(arg0)
{
    if (0 || global.playerGridX == -4)
        return [];
    
    var _villagesArrayLength = array_length(arg0);
    var _situationsArray = [];
    
    for (var _i = 0; _i < _villagesArrayLength; _i++)
    {
        var _villageDataStruct = arg0[_i];
        var _villageX = _villageDataStruct.x;
        var _villageY = _villageDataStruct.y;
        var _situationsDataMap = scr_globaltile_get("situationsDataMap", _villageX, _villageY, -1);
        
        if (_situationsDataMap != -1)
        {
            var _situationDataMap = ds_map_find_value_ext(_situationsDataMap, "mainMap", -1);
            
            if (_situationDataMap != -1)
                array_push(_situationsArray, ds_map_find_value_ext(_situationDataMap, "key", "N/A"));
        }
    }
    
    return _situationsArray;
}
