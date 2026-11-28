function scr_gold_write_off(arg0, arg1 = undefined, arg2 = false, arg3 = false, arg4 = -4)
{
    var _ownerObjectIndex = -4;
    var _checkingArray = -1;
    var _trade_inv_exists = instance_exists(o_trade_inventory);
    
    if (__is_undefined(arg1))
    {
        arg1 = instance_find(o_trade_inventory, 0);
        _ownerObjectIndex = 4749;
    }
    else if (arg1 != -4)
    {
        _ownerObjectIndex = arg1.object_index;
    }
    
    if (_ownerObjectIndex == 4749)
        _checkingArray = [arg1];
    else
        _checkingArray = scr_inventory_get_right_all();
    
    if (arg2 && (scr_is_brynn() || gml_Script_scr_bounty_shop_is_open()))
    {
        with (o_inv_exchange_bill)
        {
            if (id != arg4 && (!_trade_inv_exists || scr_array_get_index(_checkingArray, owner) == -1))
            {
                var gold_change = arg0 - stack;
                stack -= arg0;
                
                if (stack <= 0)
                    scr_item_destroy();
                
                if (gold_change <= 0)
                    arg0 = 0;
                else
                    arg0 = gold_change;
            }
        }
    }
    
    if (arg0 > 0)
    {
        var _gold_array = [];
        
        var _compareFunction = function(arg0, arg1)
        {
            return arg0.stack - arg1.stack;
        };
        
        with (o_inv_gold)
        {
            if (!_trade_inv_exists || scr_array_get_index(_checkingArray, owner) == -1)
                array_push(_gold_array, id);
        }
        
        array_sort(_gold_array, _compareFunction);
        var _gold_array_length = array_length(_gold_array);
        var i = 0;
        
        while (i < _gold_array_length)
        {
            with (_gold_array[i])
            {
                var gold_change = arg0 - stack;
                stack -= arg0;
                
                if (stack <= 0)
                    scr_item_destroy();
                
                if (gold_change <= 0)
                    arg0 = 0;
                else
                    arg0 = gold_change;
            }
            
            if (arg0 <= 0)
                break;
            else
                i++;
        }
    }
    
    if (arg0 > 0)
    {
        var _container_array = [9683, 4774, 2044, 1600, 2149];
        var _container_length = array_length(_container_array);
        var _container_info = [];
        
        for (i = 0; i < _container_length; i++)
        {
            with (_container_array[i])
            {
                var _gold_total = 0;
                
                if (!_trade_inv_exists || scr_array_get_index(_checkingArray, owner) == -1)
                    array_push(_container_info, [id, ds_map_find_value_ext(data, "Stack", 0)]);
            }
        }
        
        array_sort(_container_info, function(arg0, arg1)
        {
            return argument0[1] - argument1[1];
        });
        var _container_info_length = array_length(_container_info);
        var _sorted_containers = [];
        
        for (i = 0; i < _container_info_length; i++)
            array_push(_sorted_containers, _container_info[i][0]);
        
        var _sorted_containers_length = array_length(_sorted_containers);
        var i = 0;
        
        while (i < _sorted_containers_length)
        {
            with (_sorted_containers[i])
            {
                var _loot_list = ds_map_find_value(data, "lootList");
                arg0 = scr_gold_change_in_container(arg0, _loot_list, data);
                
                if (!arg0)
                {
                }
            }
            
            if (!arg0)
                break;
            else
                i++;
        }
    }
    
    if (arg0 > 0 && (arg3 || instance_exists(o_stash_inventory)))
    {
        var _list_array = [global.caravanStashDataList1, global.caravanStashDataList2, global.caravanStashDataList3, global.caravanStashDataList4];
        var _list_array_size = array_length(_list_array);
        var i = 0;
        
        while (i < _list_array_size)
        {
            var _stash_list = _list_array[i];
            arg0 = scr_gold_change_in_container(arg0, _stash_list, undefined, "o_inv_gold", true);
            
            if (!arg0)
                break;
            else
                i++;
        }
    }
    
    scr_gold_count();
}

function scr_gold_change_in_container(arg0, arg1, arg2 = undefined, arg3 = "o_inv_gold", arg4 = false)
{
    scr_sort_item_in_container(arg1, 6, true);
    var _size = ds_list_size(arg1) - 1;
    
    for (var i = _size; i >= 0; i--)
    {
        var _loot = ds_list_find_value(arg1, i);
        var _item_in_list = ds_list_find_value(_loot, 0);
        
        if (_item_in_list == arg3)
        {
            arg0 = scr_gold_change_inside(arg2, _loot, arg0, arg1, i);
        }
        else
        {
            var _item_asset = __asset_get_index(_item_in_list);
            
            if (object_is_ancestor(_item_asset, c_inv_moneybag))
            {
                var _data = ds_list_find_value(_loot, 1);
                var _moneybag_list = ds_map_find_value(_data, "lootList");
                var _moneybag_size = ds_list_size(_moneybag_list) - 1;
                scr_sort_item_in_container(_moneybag_list, 6, true);
                
                for (var j = _moneybag_size; j >= 0; j--)
                {
                    var _moneybag_loot = ds_list_find_value(_moneybag_list, j);
                    _item_in_list = ds_list_find_value(_moneybag_loot, 0);
                    
                    if (_item_in_list == "o_inv_gold")
                    {
                        var _prev_stack = ds_map_find_value(_data, "Stack");
                        arg0 = scr_gold_change_inside(_data, _moneybag_loot, arg0, _moneybag_list, j);
                        var _stack = ds_map_find_value(_data, "Stack");
                        
                        if (!__is_undefined(arg2))
                            scr_stack_data_replace(_prev_stack, _stack, arg2);
                    }
                    else if (arg4)
                    {
                        var _asset = __asset_get_index(_item_in_list);
                        
                        if (_asset != -1)
                        {
                            if (object_is(_asset, 4771))
                            {
                                var _data_inside = ds_list_find_value(_moneybag_loot, 1);
                                var _moneybag_list_inside = ds_map_find_value(_data_inside, "lootList");
                                var _prev_stack = ds_map_find_value(_data_inside, "Stack");
                                arg0 = scr_gold_change_in_container(arg0, _moneybag_list_inside, _data_inside);
                                var _stack = ds_map_find_value(_data_inside, "Stack");
                                scr_stack_data_replace(_prev_stack, _stack, _data);
                            }
                        }
                    }
                    
                    if (arg0 <= 0)
                        return arg0;
                }
            }
        }
        
        if (arg0 <= 0)
            return arg0;
    }
    
    return arg0;
}

function scr_gold_change_inside(arg0, arg1, arg2, arg3, arg4)
{
    var _item_stack = ds_list_find_value(arg1, 6);
    var _gold_change = arg2 - _item_stack;
    var _data = ds_list_find_value(arg1, 1);
    _item_stack = max(0, _item_stack - arg2);
    
    if (!__is_undefined(arg0) && ds_list_find_value(arg1, 0) == "o_inv_gold")
        scr_stack_data_replace(ds_list_find_value(arg1, 6), _item_stack, arg0);
    
    if (_item_stack == 0)
    {
        arg1 = __dsDebuggerListDestroy(arg1);
        ds_list_delete(arg3, arg4);
    }
    else
    {
        ds_list_set(arg1, 6, _item_stack);
    }
    
    if (_gold_change < 0)
        _gold_change = 0;
    
    return _gold_change;
}
