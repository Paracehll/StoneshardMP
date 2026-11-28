function scr_delete_item(arg0, arg1 = false, arg2 = -4, arg3 = 1)
{
    var _item_array = [];
    var _item_id = arg0;
    var _count = 0;
    var _is_equipped = false;
    
    if (is_real(arg0))
    {
        _item_id = object_get_name(arg0);
        
        with (arg0)
        {
            if (!arg1)
            {
                array_push(_item_array, data);
            }
            else
            {
                _count++;
                scr_item_destroy();
                
                if (arg3 == _count)
                    return true;
            }
        }
        
        with (c_inv_moneybag)
        {
            var _loot_list = ds_map_find_value(data, "lootList");
            
            if (!arg1)
            {
                _item_array = scr_search_item_data(_loot_list, _item_id, _item_array);
            }
            else
            {
                repeat (arg3)
                {
                    _count += scr_delete_item_data(_loot_list, _item_id, arg2, data);
                    
                    if (arg3 == _count)
                        return true;
                }
            }
        }
        
        if (scr_caravanPositionGetDistance() == 0)
        {
            var _list_array = [global.caravanStashDataList1, global.caravanStashDataList2, global.caravanStashDataList3, global.caravanStashDataList4];
            var _array_size = array_length(_list_array);
            
            for (var i = 0; i < _array_size; i++)
            {
                var _loot_list = _list_array[i];
                
                if (!arg1)
                {
                    _item_array = scr_search_item_data(_loot_list, _item_id, _item_array);
                }
                else
                {
                    repeat (arg3)
                    {
                        _count += scr_delete_item_data(_loot_list, _item_id, arg2);
                        
                        if (arg3 == _count)
                            return true;
                    }
                }
            }
        }
    }
    else
    {
        with (o_inv_slot)
        {
            if (!equipped && !is_deactivated)
            {
                if (ds_map_find_value(data, "idName") == arg0 && (arg2 == -4 || data == arg2))
                {
                    if (!arg1)
                    {
                        array_push(_item_array, data);
                    }
                    else
                    {
                        _count++;
                        scr_item_destroy();
                        
                        if (arg3 == _count)
                            return true;
                    }
                }
            }
        }
        
        with (c_inv_moneybag)
        {
            var _loot_list = ds_map_find_value(data, "lootList");
            
            if (!arg1)
            {
                _item_array = scr_search_item_data(_loot_list, _item_id, _item_array);
            }
            else
            {
                repeat (arg3)
                {
                    _count += scr_delete_item_data(_loot_list, _item_id, arg2, data);
                    
                    if (arg3 == _count)
                        return true;
                }
            }
        }
        
        if (instance_exists(o_caravan_stash))
        {
            var _list_array = [global.caravanStashDataList1, global.caravanStashDataList2, global.caravanStashDataList3, global.caravanStashDataList4];
            var _array_size = array_length(_list_array);
            
            for (var i = 0; i < _array_size; i++)
            {
                var _loot_list = _list_array[i];
                
                if (!arg1)
                {
                    _item_array = scr_search_item_data(_loot_list, _item_id, _item_array);
                }
                else
                {
                    repeat (arg3)
                    {
                        _count += scr_delete_item_data(_loot_list, _item_id, arg2);
                        
                        if (arg3 == _count)
                            return true;
                    }
                }
            }
        }
        
        with (o_inv_slot)
        {
            if (equipped || is_deactivated)
            {
                if (ds_map_find_value(data, "idName") == arg0 && !ds_map_find_value(data, "is_cursed") && (arg2 == -4 || data == arg2))
                {
                    if (!arg1)
                    {
                        _is_equipped = true;
                        ds_map_set(data, "temp_equipped", true);
                        array_push(_item_array, data);
                    }
                    else
                    {
                        _count++;
                        scr_item_destroy();
                        
                        if (arg3 == _count)
                            return true;
                    }
                }
            }
        }
    }
    
    var _item_array_length = array_length(_item_array);
    
    if (_item_array_length > 1)
    {
        var _compareFunctionQuality = function(arg0, arg1)
        {
            return sign(ds_map_find_value_ext(arg0, "quality", 0) - ds_map_find_value_ext(arg1, "quality", 0));
        };
        
        var _compareFunctionDurability = function(arg0, arg1)
        {
            return sign(ds_map_find_value_ext(arg0, "Duration", 0) - ds_map_find_value_ext(arg1, "Duration", 0));
        };
        
        var _compareFunctionEquipped = function(arg0, arg1)
        {
            return sign(ds_map_find_value_ext(arg0, "temp_equipped", 0) - ds_map_find_value_ext(arg1, "temp_equipped", 0));
        };
        
        array_sort(_item_array, _compareFunctionDurability);
        array_sort(_item_array, _compareFunctionQuality);
        array_sort(_item_array, _compareFunctionEquipped);
    }
    
    if (_item_array_length > 0)
    {
        if (_is_equipped)
        {
            for (var i = 0; i < _item_array_length; i++)
            {
                var _array_data = _item_array[i];
                
                if (ds_map_find_value(_array_data, "temp_equipped"))
                    ds_map_delete(_array_data, "temp_equipped");
            }
        }
        
        if (arg3 == 1)
            return scr_delete_item(arg0, true, _item_array[0]);
        else
            return scr_delete_item(arg0, true, -4, arg3);
    }
}
