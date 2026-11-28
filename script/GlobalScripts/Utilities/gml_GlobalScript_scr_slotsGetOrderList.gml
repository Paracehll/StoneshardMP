function scr_slotsGetOrderList()
{
    var _orderList = __dsDebuggerListCreate();
    var _datesNamesArray = [];
    var _datesNamesArrayLength = 0;
    
    for (var _i = 1; _i <= 10; _i++)
    {
        var _slotDirName = "character_" + string(_i);
        var _slotMap = scr_slotMapLoad(_slotDirName);
        
        if (_slotMap != -4)
        {
            _datesNamesArray[_datesNamesArrayLength][0] = ds_map_find_value(_slotMap, "dateTime");
            _datesNamesArray[_datesNamesArrayLength][1] = _slotDirName;
            _datesNamesArrayLength++;
            _slotMap = __dsDebuggerMapDestroy(_slotMap);
        }
    }
    
    if (_datesNamesArrayLength)
    {
        _datesNamesArray = scr_slotDatesNamesSort(_datesNamesArray);
        
        for (var _i = 0; _i < _datesNamesArrayLength; _i++)
            ds_list_add(_orderList, _datesNamesArray[_i][1]);
    }
    
    return _orderList;
}
