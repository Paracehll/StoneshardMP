function scr_caravanFodderGet(arg0 = true, arg1 = true)
{
    var _fodder_count = 0;
    
    if (arg0)
    {
        with (o_inv_caravan_fodder)
        {
            if (instance_exists(owner))
            {
                if (owner.object_index != o_trade_inventory)
                    _fodder_count += stack;
            }
        }
    }
    
    if (arg1)
    {
        var _stash_array = [global.caravanStashDataList1, global.caravanStashDataList2, global.caravanStashDataList3, global.caravanStashDataList4];
        var _stash_array_size = array_length(_stash_array);
        
        for (var i = 0; i < _stash_array_size; i++)
        {
            var _stash_list = _stash_array[i];
            var _stash_list_size = ds_list_size(_stash_list);
            
            if (instance_exists(o_stash_inventory) && _stash_list == o_stash_inventory.stashList)
                continue;
            
            for (var j = 0; j < _stash_list_size; j++)
            {
                var _item = ds_list_find_value(_stash_list, j);
                
                if (ds_list_find_value(_item, 0) == "o_inv_caravan_fodder")
                    _fodder_count += ds_list_find_value(_item, 6);
            }
        }
    }
    
    return _fodder_count;
}
