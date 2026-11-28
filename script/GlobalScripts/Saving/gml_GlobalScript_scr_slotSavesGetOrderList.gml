function scr_slotSavesGetOrderList(arg0)
{
    var _orderList = __dsDebuggerListCreate();
    
    if (scr_slotExists(arg0))
    {
        var _datesNamesArray = [];
        var _datesNamesArrayLength = 0;
        var _savesTypesArray = [0, scr_slotSavesGetMax(0), 1, scr_slotSavesGetMax(1), 2, scr_slotSavesGetMax(2)];
        var _savesTypesArrayLength = array_length(_savesTypesArray);
        
        for (var _i = 0; _i < _savesTypesArrayLength; _i += 2)
        {
            var _savesType = _savesTypesArray[_i];
            var _savesMax = _savesTypesArray[_i + 1];
            
            for (var _j = 1; _j <= _savesMax; _j++)
            {
                var _saveDirName = scr_slotSaveGetDirName(_savesType, _j);
                var _saveMap = scr_slotSaveMapLoad(arg0, _saveDirName);
                
                if (_saveMap != -4)
                {
                    _datesNamesArray[_datesNamesArrayLength][0] = ds_map_find_value(_saveMap, "dateTime");
                    _datesNamesArray[_datesNamesArrayLength][1] = _saveDirName;
                    _datesNamesArrayLength++;
                    _saveMap = __dsDebuggerMapDestroy(_saveMap);
                }
            }
        }
        
        if (_datesNamesArrayLength)
        {
            _datesNamesArray = scr_slotDatesNamesSort(_datesNamesArray);
            
            for (var _i = 0; _i < _datesNamesArrayLength; _i++)
                ds_list_add(_orderList, _datesNamesArray[_i][1]);
        }
    }
    
    return _orderList;
}
