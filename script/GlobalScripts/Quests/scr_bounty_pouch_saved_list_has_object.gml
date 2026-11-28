function scr_bounty_pouch_saved_list_has_object()
{
    var _loot_list = argument[0];
    var _target_name = argument[1];
    
    if (!ds_exists(_loot_list, ds_type_list))
        return false;
    
    var _scan_fn = asset_get_index("scr_bounty_pouch_saved_list_has_object");
    
    for (var _i = 0; _i < ds_list_size(_loot_list); _i++)
    {
        var _entry = ds_list_find_value(_loot_list, _i);
        
        if (!ds_exists(_entry, ds_type_list))
            continue;
        
        if (ds_list_find_value(_entry, 0) == _target_name)
            return true;
        
        var _entry_data = ds_list_find_value(_entry, 1);
        
        if (ds_exists(_entry_data, ds_type_map))
        {
            var _nested_list = ds_map_find_value_ext(_entry_data, "lootList", -4);
            
            if (_scan_fn != -1 && ds_exists(_nested_list, ds_type_list) && script_execute(_scan_fn, _nested_list, _target_name))
                return true;
        }
    }
    
    return false;
}
