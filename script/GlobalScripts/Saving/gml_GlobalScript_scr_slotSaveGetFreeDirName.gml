function scr_slotSaveGetFreeDirName(arg0, arg1)
{
    var _orderList = scr_slotSavesGetOrderList(arg0);
    var _orderListSize = ds_list_size(_orderList);
    var _savesMax = scr_slotSavesGetMax(arg1);
    var _name = "N/A";
    
    for (var _i = 1; _i <= _savesMax; _i++)
    {
        var _saveDirName = scr_slotSaveGetDirName(arg1, _i);
        
        if (ds_list_find_index(_orderList, _saveDirName) < 0)
        {
            _name = _saveDirName;
            break;
        }
    }
    
    if (_name == "N/A")
    {
        var _i = _orderListSize - 1;
        
        while (_i >= 0)
        {
            var _saveDirName = ds_list_find_value(_orderList, _i);
            
            if (scr_slotSaveGetType(_saveDirName) == arg1)
            {
                _name = _saveDirName;
                break;
            }
            
            _i--;
        }
        
        scr_slotSaveDelete(arg0, _name);
    }
    
    _orderList = __dsDebuggerListDestroy(_orderList);
    return _name;
}
