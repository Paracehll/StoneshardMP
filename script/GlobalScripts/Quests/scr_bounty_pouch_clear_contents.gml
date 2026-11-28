function scr_bounty_pouch_clear_contents()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    
    if (_get_item == -1)
        return false;
    
    var _item = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_item))
        return false;
    
    if (variable_instance_exists(_item, "is_open") && _item.is_open && variable_instance_exists(_item, "container_id") && instance_exists(_item.container_id))
    {
        var _container = _item.container_id;
        
        with (o_inv_slot)
        {
            if (owner == _container)
                scr_item_destroy(id);
        }
    }
    else
    {
        var _loot = ds_map_find_value_ext(_item.data, "lootList", -4);
        
        if (ds_exists(_loot, ds_type_list))
        {
            var _i = ds_list_size(_loot) - 1;
            
            while (_i >= 0)
            {
                var _entry = ds_list_find_value(_loot, _i);
                
                if (ds_exists(_entry, ds_type_list))
                {
                    __dsDebuggerListDestroy(_entry);
                    ds_list_delete(_loot, _i);
                }
                
                _i--;
            }
        }
    }
    
    if (ds_map_exists(_item.data, "Stack"))
        ds_map_replace(_item.data, "Stack", 0);
    
    if (ds_map_exists(_item.data, "bp_full_amount"))
        ds_map_replace(_item.data, "bp_full_amount", 0);
    
    return true;
}
