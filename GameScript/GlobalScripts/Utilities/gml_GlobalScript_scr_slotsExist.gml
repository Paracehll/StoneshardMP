function scr_slotsExist()
{
    var _exist = false;
    var _slotsOrderList = scr_slotsGetOrderList();
    var _slotsOrderListSize = ds_list_size(_slotsOrderList);
    
    for (var _i = 0; _i < _slotsOrderListSize; _i++)
    {
        var _slotDirName = ds_list_find_value(_slotsOrderList, _i);
        
        if (1 || (0 && scr_slotIsPrologue(_slotDirName)))
        {
            _exist = true;
            break;
        }
    }
    
    _slotsOrderList = __dsDebuggerListDestroy(_slotsOrderList);
    return _exist;
}
