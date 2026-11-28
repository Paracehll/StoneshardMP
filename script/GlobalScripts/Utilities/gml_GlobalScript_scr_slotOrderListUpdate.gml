function scr_slotOrderListUpdate(arg0, arg1, arg2 = false)
{
    var _orderListSize = ds_list_size(arg1);
    var _index = ds_list_find_index(arg1, arg0);
    
    if (_index >= 0)
        ds_list_delete(arg1, _index);
    
    if (!arg2)
        ds_list_insert(arg1, 0, arg0);
}
