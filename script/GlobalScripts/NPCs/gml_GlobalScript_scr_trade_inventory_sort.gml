function scr_trade_inventory_sort(arg0)
{
    var _lootListSize = ds_list_size(arg0);
    
    if (_lootListSize)
    {
        var _array = false;
        
        for (var _i = 0; _i < _lootListSize; _i++)
            _array[_i] = ds_list_find_value(arg0, _i);
        
        var _itemsArray = scr_items_sort(_array);
        var _itemsArrayLength = array_length(_itemsArray);
        __dsDebuggerListClear(arg0);
        
        for (var _i = 0; _i < _itemsArrayLength; _i++)
        {
            var _instancesArray = _itemsArray[_i][2];
            var _instancesArrayLength = array_length(_instancesArray);
            
            for (var _j = 0; _j < _instancesArrayLength; _j++)
                ds_list_add(arg0, _instancesArray[_j]);
        }
    }
}
