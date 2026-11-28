function scr_bounty_pouch_get_content_amount()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    
    if (_get_item == -1)
        return 0;
    
    var _item = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_item))
        return 0;
    
    var _amount = 0;
    
    if (variable_instance_exists(_item, "is_open") && _item.is_open && variable_instance_exists(_item, "container_id") && instance_exists(_item.container_id))
    {
        var _container = _item.container_id;
        
        with (o_inv_slot)
        {
            if (owner == _container)
            {
                var _item_amount = 1;
                
                if (variable_instance_exists(id, "stack") && is_real(stack) && stack > 0)
                    _item_amount = stack;
                
                _amount += _item_amount;
            }
        }
    }
    else
    {
        var _loot = ds_map_find_value_ext(_item.data, "lootList", -4);
        
        if (ds_exists(_loot, ds_type_list))
        {
            for (var _i = 0; _i < ds_list_size(_loot); _i++)
            {
                var _entry = ds_list_find_value(_loot, _i);
                
                if (!ds_exists(_entry, ds_type_list))
                    continue;
                
                var _stack = ds_list_find_value(_entry, 6);
                
                if (is_real(_stack) && _stack > 0)
                    _amount += _stack;
                else
                    _amount += 1;
            }
        }
    }
    
    return _amount;
}
