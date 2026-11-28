function scr_bounty_pouch_has_only_required_currency()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    
    if (_get_item == -1)
        return false;
    
    var _item = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_item))
        return false;
    
    var _level = ds_map_find_value_ext(_item.data, "bp_level", 1);
    
    if (_level >= 4)
        return false;
    
    var _required_object = asset_get_index("o_inv_gold");
    
    if (_level == 3)
        _required_object = asset_get_index("o_inv_old_coin");
    
    if (_required_object == -1)
        return false;
    
    var _required_name = object_get_name(_required_object);
    var _found = false;
    var _valid = true;
    
    if (variable_instance_exists(_item, "is_open") && _item.is_open && variable_instance_exists(_item, "container_id") && instance_exists(_item.container_id))
    {
        var _container = _item.container_id;
        
        with (o_inv_slot)
        {
            if (owner == _container)
            {
                _found = true;
                
                if (object_index != _required_object)
                    _valid = false;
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
                
                _found = true;
                
                if (ds_list_find_value(_entry, 0) != _required_name)
                {
                    _valid = false;
                    break;
                }
            }
        }
    }
    
    return _found && _valid;
}
