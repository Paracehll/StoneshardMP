function scr_bounty_pouch_player_has_object()
{
    var _target_name = argument[0];
    var _target_object = asset_get_index(_target_name);
    var _scan_fn = asset_get_index("scr_bounty_pouch_saved_list_has_object");
    
    if (_scan_fn == -1)
        return false;
    
    var _found = false;
    
    with (o_inv_slot)
    {
        if (_found || !variable_instance_exists(id, "data") || !is_numeric(data) || !ds_exists(data, ds_type_map))
            continue;
        
        var _belongs_to_player = false;
        var _current_owner = variable_instance_exists(id, "owner") ? owner : -4;
        
        repeat (6)
        {
            if (!instance_exists(_current_owner))
                break;
            
            if (_current_owner.object_index == o_inventory)
            {
                _belongs_to_player = true;
                break;
            }
            
            if (!variable_instance_exists(_current_owner, "owner"))
                break;
            
            _current_owner = _current_owner.owner;
        }
        
        if (_belongs_to_player)
        {
            if (object_index == _target_object)
            {
                _found = true;
            }
            else
            {
                var _loot_list = ds_map_find_value_ext(data, "lootList", -4);
                
                if (ds_exists(_loot_list, ds_type_list) && script_execute(_scan_fn, _loot_list, _target_name))
                    _found = true;
            }
        }
    }
    
    return _found;
}
