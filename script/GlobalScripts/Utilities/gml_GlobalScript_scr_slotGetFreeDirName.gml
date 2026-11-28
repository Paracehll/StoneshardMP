function scr_slotGetFreeDirName()
{
    var _orderList = scr_slotsGetOrderList();
    var _orderListSize = ds_list_size(_orderList);
    var _name = "N/A";
    
    for (var _i = 1; _i <= 10; _i++)
    {
        var _slotDirName = "character_" + string(_i);
        
        if (ds_list_find_index(_orderList, _slotDirName) < 0)
        {
            _name = _slotDirName;
            break;
        }
    }
    
    if (_name == "N/A")
    {
        _name = ds_list_find_value(_orderList, _orderListSize - 1);
        scr_slotDelete(_name);
    }
    
    _orderList = __dsDebuggerListDestroy(_orderList);
    return _name;
}
