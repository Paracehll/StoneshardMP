function scr_bounty_pouch_migrate_basket_layout()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    
    if (_get_item == -1)
        return false;
    
    var _item = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_item) || _item.object_index != asset_get_index("o_inv_bounty_basket"))
        return false;
    
    if (ds_map_find_value_ext(_item.data, "bp_basket_layout", 0) >= 2)
        return true;
    
    var _old_list = ds_map_find_value_ext(_item.data, "lootList", -4);
    
    if (!ds_exists(_old_list, ds_type_list))
    {
        ds_map_set(_item.data, "bp_basket_layout", 2);
        return true;
    }
    
    var _new_list = __dsDebuggerListCreate();
    var _migrated = true;
    
    for (var _i = 0; _i < ds_list_size(_old_list); _i++)
    {
        var _entry = ds_list_find_value(_old_list, _i);
        
        if (!ds_exists(_entry, ds_type_list))
        {
            _migrated = false;
            break;
        }
        
        var _object_name = ds_list_find_value(_entry, 0);
        var _object = asset_get_index(_object_name);
        var _entry_data = ds_list_find_value(_entry, 1);
        var _charge = ds_list_find_value(_entry, 5);
        var _stack = ds_list_find_value(_entry, 6);
        
        if (_object == -1 || !ds_exists(_entry_data, ds_type_map))
        {
            _migrated = false;
            break;
        }
        
        var _added = false;
        
        with (_item)
            _added = scr_container_add_new_item(_object, _stack, _charge, _new_list, false, -4, _entry_data);
        
        if (!_added)
        {
            _migrated = false;
            break;
        }
        
        var _new_entry = ds_list_find_value(_new_list, ds_list_size(_new_list) - 1);
        
        if (ds_exists(_new_entry, ds_type_list))
            ds_list_set(_new_entry, 4, ds_list_find_value(_entry, 4));
    }
    
    if (!_migrated)
    {
        __dsDebuggerListDestroy(_new_list);
        return false;
    }
    
    ds_map_change_list(_item.data, "lootList", _new_list);
    ds_map_set(_item.data, "bp_basket_layout", 2);
    return true;
}
