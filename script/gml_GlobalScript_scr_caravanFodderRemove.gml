function scr_caravanFodderRemove(arg0, arg1 = true, arg2 = true)
{
    if (arg1)
    {
        with (o_inv_caravan_fodder)
        {
            var _fodder_change = arg0 - stack;
            stack -= arg0;
            
            if (stack <= 0)
                scr_item_destroy();
            
            if (_fodder_change > 0)
                arg0 = _fodder_change;
            else
                return 1;
        }
    }
    
    if (arg2)
    {
        var _stash_array = [global.caravanStashDataList1, global.caravanStashDataList2, global.caravanStashDataList3, global.caravanStashDataList4];
        var _fodder_count = 0;
        var _stash_array_size = array_length(_stash_array);
        
        for (var i = 0; i < _stash_array_size; i++)
        {
            var _stash_list = _stash_array[i];
            var _stash_list_size = ds_list_size(_stash_list);
            var j = _stash_list_size - 1;
            
            while (j >= 0)
            {
                var _item = ds_list_find_value(_stash_list, j);
                
                if (ds_list_find_value(_item, 0) == "o_inv_caravan_fodder")
                {
                    var _item_stack = ds_list_find_value(_item, 6);
                    var _fodder_change = arg0 - _item_stack;
                    _item_stack -= arg0;
                    
                    if (_item_stack <= 0)
                    {
                        _item = __dsDebuggerListDestroy(_item);
                        ds_list_delete(_stash_list, j);
                    }
                    else
                    {
                        ds_list_set(_item, 6, _item_stack);
                    }
                    
                    if (_fodder_change > 0)
                        arg0 = _fodder_change;
                    else
                        return 1;
                }
                
                j--;
            }
        }
    }
}
