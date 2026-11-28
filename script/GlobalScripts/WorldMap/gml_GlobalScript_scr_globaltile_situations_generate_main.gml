function scr_globaltile_situations_generate_main()
{
    if (0 || global.playerGridX == -4)
        exit;
    
    if (scr_chance_value(20))
    {
        var _villagesArrayRandomized = [];
        var _villagesArray = scr_glmap_getLocationByClass("Village");
        var _villagesArrayLength = array_length(_villagesArray);
        var _situationsKeysActiveArray = scr_globaltile_situations_get_active_main(_villagesArray);
        var _situationsKeysActiveArrayLength = array_length(_situationsKeysActiveArray);
        array_copy(_villagesArrayRandomized, 0, _villagesArray, 0, _villagesArrayLength);
        array_shuffle(_villagesArrayRandomized);
        
        for (var _i = 0; _i < _villagesArrayLength; _i++)
        {
            var _villageDataStruct = _villagesArrayRandomized[_i];
            var _villageX = _villageDataStruct.x;
            var _villageY = _villageDataStruct.y;
            var _situationsDataMap = scr_globaltile_get("situationsDataMap", _villageX, _villageY, -1);
            
            if (_situationsDataMap == -1)
            {
                var _villageKey = scr_globaltile_get("Location", _villageX, _villageY);
                var _villageSituationsKeysPoolArray = scr_settlementSituationsGet(_villageKey);
                var _villageSituationsKeysPoolArrayLength = array_length(_villageSituationsKeysPoolArray);
                
                if (_villageSituationsKeysPoolArrayLength > 0 && _situationsKeysActiveArrayLength > 0)
                {
                    _villageSituationsKeysPoolArray = array_difference(_situationsKeysActiveArray, _villageSituationsKeysPoolArray);
                    _villageSituationsKeysPoolArrayLength = array_length(_villageSituationsKeysPoolArray);
                }
                
                if (_villageSituationsKeysPoolArrayLength > 0)
                {
                    var _situationIndex = irandom_range(0, _villageSituationsKeysPoolArrayLength - 1);
                    var _situationKey = _villageSituationsKeysPoolArray[_situationIndex];
                    scr_globaltile_situations_queue_add(scr_settlementSituationCreate(_situationKey), _villageX, _villageY);
                    __show_debug_message("[SETTLEMENT SITUATION] Regular added on " + _villageDataStruct.name + " [" + string(_villageX) + ", " + string(_villageY) + "] with key \"" + _situationKey + "\"");
                    break;
                }
            }
        }
    }
}
