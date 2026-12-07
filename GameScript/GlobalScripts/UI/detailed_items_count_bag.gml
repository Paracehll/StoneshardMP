function detailed_items_count_bag(arg0)
{
    var _idName = arg0;
    var _asset = -4;
    var _cleanName = "";
    var _fullName = "";
    
    if (is_string(_idName))
    {
        _cleanName = _idName;
        
        if (string_pos("o_inv_", _cleanName) == 1)
            _cleanName = string_delete(_cleanName, 1, 6);
        
        _cleanName = string_lower(_cleanName);
        _fullName = "o_inv_" + _cleanName;
        _asset = __asset_get_index(_fullName);
    }
    else if (is_numeric(_idName))
    {
        _asset = _idName;
        _fullName = object_get_name(_asset);
        _cleanName = string_lower(_fullName);
        
        if (string_pos("o_inv_", _cleanName) == 1)
            _cleanName = string_delete(_cleanName, 1, 6);
    }
    
    var _count = 0;
    
    with (o_inv_slot)
    {
        if (!slotDestroyed)
        {
            var _isPlayerOwner = true;
            
            if (owner != -4)
            {
                if (instance_is(owner, 4749) || instance_is(owner, 2464) || instance_is(owner, 2465) || instance_is(owner, 1970) || instance_is(owner, 2229) || instance_is(owner, 4753))
                    _isPlayerOwner = false;
            }
            
            if (_isPlayerOwner)
            {
                var _match = false;
                
                if (_asset != -4 && (object_index == _asset || object_is_ancestor(object_index, _asset)))
                {
                    _match = true;
                }
                else if (string_lower(object_get_name(object_index)) == _fullName)
                {
                    _match = true;
                }
                else if (variable_instance_exists(id, "loot_object") && loot_object != -4 && (loot_object == _asset || string_lower(object_get_name(loot_object)) == _fullName || string_lower(object_get_name(loot_object)) == ("o_inv_" + _cleanName)))
                {
                    _match = true;
                }
                else if (variable_instance_exists(id, "idName") && is_string(idName) && (string_lower(idName) == _cleanName || string_lower(idName) == _fullName))
                {
                    _match = true;
                }
                else if (variable_instance_exists(id, "data") && ds_exists(data, ds_type_map))
                {
                    var _dataId = string_lower(string(ds_map_find_value_ext(data, "idName", "")));
                    
                    if (_dataId == _cleanName || _dataId == _fullName)
                        _match = true;
                }
                
                if (_match)
                {
                    var _stackAmount = (variable_instance_exists(id, "can_stack") && can_stack && variable_instance_exists(id, "stack") && is_numeric(stack) && stack > 1) ? stack : 1;
                    _count += _stackAmount;
                }
            }
        }
    }
    
    with (c_inv_moneybag)
    {
        if (!is_open && variable_instance_exists(id, "data") && ds_exists(data, ds_type_map))
        {
            var _loot_list = ds_map_find_value_ext(data, "lootList", -4);
            
            if (is_numeric(_loot_list) && ds_exists(_loot_list, ds_type_list))
            {
                var _lsize = ds_list_size(_loot_list);
                
                for (var _li = 0; _li < _lsize; _li++)
                {
                    var _loot = ds_list_find_value(_loot_list, _li);
                    
                    if (is_numeric(_loot) && ds_exists(_loot, ds_type_list))
                    {
                        var _loName = string_lower(string(ds_list_find_value(_loot, 0)));
                        
                        if (_loName == _fullName || _loName == _cleanName || _loName == ("o_inv_" + _cleanName))
                            _count++;
                    }
                }
            }
        }
    }
    
    return _count;
}
