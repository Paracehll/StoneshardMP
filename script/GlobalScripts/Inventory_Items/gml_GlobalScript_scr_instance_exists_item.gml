function scr_instance_exists_item(arg0, arg1, arg2, arg3, arg4, arg5)
{
    if (variable_global_exists("__smh_scr_instance_exists_item"))
    {
        if (global.__smh_scr_instance_exists_item)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_instance_exists_item", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = "count";
    
    if (arg2 == undefined)
        arg2 = false;
    
    if (arg3 == undefined)
        arg3 = UnknownEnum.Value_0;
    
    if (arg4 == undefined)
        arg4 = "quality";
    
    if (arg5 == undefined)
        arg5 = true;
    
    var _item_array = [];
    var _check_all = arg3 == UnknownEnum.Value_0;
    var _check_inventory = arg3 & UnknownEnum.Value_1 || _check_all || arg3 & UnknownEnum.Value_8;
    var _check_stash = arg3 & UnknownEnum.Value_2 || _check_all;
    var _check_bags = arg3 & UnknownEnum.Value_4 || _check_all || arg3 & UnknownEnum.Value_8;
    var _check_full_charge = arg3 & UnknownEnum.Value_16;
    
    if (arg3 == UnknownEnum.Value_16)
        _check_inventory = true;
    
    if (arg5 && scr_caravanPositionGetDistance() != 0)
        _check_stash = false;
    
    var _item_id;
    
    if (is_string(arg0))
    {
        var _asset = __asset_get_index(arg0);
        
        if (object_exists(_asset))
            arg0 = _asset;
    }
    else if (is_numeric(arg0))
    {
        if (object_exists(arg0))
            _item_id = object_get_name(arg0);
        else if (instance_exists(arg0))
            _item_id = object_get_name(arg0.object_index);
        else
            return 0;
    }
    
    if (_check_inventory)
    {
        if (is_numeric(arg0) && object_exists(arg0))
        {
            _item_id = object_get_name(arg0);
            
            if (!arg2)
            {
                with (o_inv_slot)
                {
                    if (object_index == arg0 && !slotDestroyed && !instance_is(owner, 4749))
                    {
                        if (_check_full_charge && charge < max_charge)
                        {
                        }
                        else
                        {
                            array_push(_item_array, data);
                        }
                    }
                }
            }
        }
        else
        {
            _item_id = arg0;
            
            if (!arg2)
            {
                with (o_inv_slot)
                {
                    var _name = ds_map_find_value(data, "idName");
                    
                    if (_name == _item_id && !slotDestroyed)
                    {
                        if (!equipped || !ds_map_find_value(data, "is_cursed"))
                        {
                            if (!instance_is(owner, 4749))
                                array_push(_item_array, data);
                        }
                    }
                }
            }
            else
            {
                with (o_inv_slot)
                {
                    if (!slotDestroyed && (type == arg0 || ds_list_find_index(category, arg0) >= 0))
                    {
                        if (!instance_is(owner, 4749))
                            array_push(_item_array, data);
                    }
                }
            }
        }
    }
    
    if (_check_bags)
    {
        with (c_inv_moneybag)
        {
            if (!is_open)
            {
                var _loot_list = ds_map_find_value(data, "lootList");
                
                if (!arg2)
                    _item_array = scr_search_item_data(_loot_list, _item_id, _item_array);
                else
                    _item_array = scr_search_item_data_type(_loot_list, _item_id, _item_array);
            }
        }
    }
    
    if (_check_stash)
    {
        var _list_array = [global.caravanStashDataList1, global.caravanStashDataList2, global.caravanStashDataList3, global.caravanStashDataList4];
        var _array_size = array_length(_list_array);
        var _stash_list = instance_exists(o_stash_inventory) ? o_stash_inventory.stashList : -4;
        
        for (var i = 0; i < _array_size; i++)
        {
            var _loot_list = _list_array[i];
            
            if (_loot_list == _stash_list)
                continue;
            
            if (!arg2)
                _item_array = scr_search_item_data(_loot_list, _item_id, _item_array);
            else
                _item_array = scr_search_item_data_type(_loot_list, _item_id, _item_array);
        }
    }
    
    var _item_array_length = array_length(_item_array);
    
    if (arg1 == "count")
    {
        return _item_array_length;
    }
    else if (arg1 == "array")
    {
        return _item_array;
    }
    else
    {
        if (_item_array_length > 1)
        {
            var _compareFunction = -4;
            
            if (arg4 == "quality")
            {
                _compareFunction = function(arg0, arg1)
                {
                    return sign(ds_map_find_value_ext(arg0, "quality", 0) - ds_map_find_value_ext(arg1, "charge", 0));
                };
            }
            else if (arg4 == "charge")
            {
                _compareFunction = function(arg0, arg1)
                {
                    return sign(ds_map_find_value_ext(arg0, "charge", 0) - ds_map_find_value_ext(arg1, "charge", 0));
                };
            }
            else if (arg4 == "duration")
            {
                _compareFunction = function(arg0, arg1)
                {
                    return sign(ds_map_find_value_ext(arg0, "Duration", 0) - ds_map_find_value_ext(arg1, "Duration", 0));
                };
            }
            
            if (_compareFunction != -4)
                array_sort(_item_array, _compareFunction);
        }
        
        if (_item_array_length > 0)
            return _item_array[0];
        else
            return -4;
    }
}

function scr_search_item_data(arg0, arg1, arg2, arg3 = -4)
{
    var _loot_size = ds_list_size(arg0);
    
    for (var i = 0; i < _loot_size; i++)
    {
        var _loot = ds_list_find_value(arg0, i);
        var _itemdata = ds_list_find_value(_loot, 1);
        
        if (ds_list_find_value(_loot, 0) == arg1)
        {
            array_push(arg2, _itemdata);
        }
        else
        {
            var _backpack_list = ds_map_find_value(_itemdata, "lootList");
            
            if (!__is_undefined(_backpack_list))
                arg2 = scr_search_item_data(_backpack_list, arg1, arg2);
        }
    }
    
    return arg2;
}

function scr_delete_item_data(arg0, arg1, arg2 = -4, arg3 = -4)
{
    var _loot_size = ds_list_size(arg0);
    
    for (var i = 0; i < _loot_size; i++)
    {
        var _loot = ds_list_find_value(arg0, i);
        var _itemdata = ds_list_find_value(_loot, 1);
        
        if (ds_list_find_value(_loot, 0) == arg1 && (arg2 == -4 || _itemdata == arg2))
        {
            if (arg3 != -4 && arg1 == "o_inv_gold")
                scr_stack_data_replace(ds_list_find_value(_loot, 6), 0, arg3);
            
            _loot = __dsDebuggerListDestroy(_loot);
            ds_list_delete(arg0, i);
            return true;
        }
        else
        {
            var _backpack_list = ds_map_find_value(_itemdata, "lootList");
            
            if (!__is_undefined(_backpack_list))
            {
                if (scr_delete_item_data(_backpack_list, arg1, arg2, _itemdata))
                    return true;
            }
        }
    }
    
    return false;
}

function scr_search_item_data_type(arg0, arg1, arg2)
{
    var _loot_size = ds_list_size(arg0);
    
    for (var i = 0; i < _loot_size; i++)
    {
        var _loot = ds_list_find_value(arg0, i);
        var _itemdata = ds_list_find_value(_loot, 1);
        var _item_id = ds_map_find_value(_itemdata, "idName");
        var _type = scr_weapon_array_get_simple("Slot", _item_id);
        
        if (__is_undefined(_type))
        {
            var _data = ds_map_find_value(global.consum_stat_data, _item_id);
            
            if (!__is_undefined(_data))
                _type = ds_map_find_value(_data, "Cat");
        }
        
        if (_type == arg1)
        {
            array_push(arg2, _itemdata);
        }
        else
        {
            var _backpack_list = ds_map_find_value(_itemdata, "lootList");
            
            if (!__is_undefined(_backpack_list))
                arg2 = scr_search_item_data(_backpack_list, arg1, arg2);
        }
    }
    
    return arg2;
}

function scr_search_item_stack(arg0, arg1, arg2)
{
    var _loot_size = ds_list_size(arg0);
    
    for (var i = 0; i < _loot_size; i++)
    {
        var _loot = ds_list_find_value(arg0, i);
        var _itemdata = ds_list_find_value(_loot, 1);
        var _item_stack = ds_list_find_value(_loot, 6);
        
        if (ds_list_find_value(_loot, 0) == arg1)
        {
            array_push(arg2, _item_stack);
        }
        else
        {
            var _backpack_list = ds_map_find_value(_itemdata, "lootList");
            
            if (!__is_undefined(_backpack_list))
                arg2 = scr_search_item_stack(_backpack_list, arg1, arg2);
        }
    }
    
    return arg2;
}

function scr_search_inventory_instance_by_data(arg0)
{
    with (o_inv_slot)
    {
        if (data == arg0)
            return id;
    }
    
    return -4;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_4 = 4,
    Value_8 = 8,
    Value_16 = 16
}
