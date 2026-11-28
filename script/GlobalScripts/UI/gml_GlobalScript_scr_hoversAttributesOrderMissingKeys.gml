function scr_hoversAttributesOrderMissingKeys()
{
    var _ordersList = global.attribute_order_all;
    var _ordersListSize = ds_list_size(_ordersList);
    var _sumList = __dsDebuggerListCreate();
    
    for (var _i = 0; _i < _ordersListSize; _i++)
    {
        var _list = ds_list_find_value(_ordersList, _i);
        var _listSize = ds_list_size(_list);
        
        for (var _j = 0; _j < _listSize; _j++)
            ds_list_add(_sumList, ds_list_find_value(_list, _j));
    }
    
    __show_debug_message("ATTRIBUTES COUNT: " + string(ds_list_size(_sumList)));
    var _mapSize = ds_map_size(global.attribute);
    var _key = ds_map_find_first(global.attribute);
    
    repeat (_mapSize)
    {
        if (ds_list_find_index(_sumList, _key) == -1)
            __show_debug_message(_key);
        
        _key = ds_map_find_next(global.attribute, _key);
    }
    
    _sumList = __dsDebuggerListDestroy(_sumList);
}
