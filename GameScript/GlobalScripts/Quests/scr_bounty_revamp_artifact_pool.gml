function scr_bounty_revamp_artifact_pool()
{
    var _all = [];
    var _missing = [];
    
    if (!variable_global_exists("consum_stat_data") || !is_numeric(global.consum_stat_data) || !ds_exists(global.consum_stat_data, ds_type_map))
        return [_all, _missing];
    
    var _collected = undefined;
    
    if (variable_global_exists("characterDataMap") && is_numeric(global.characterDataMap) && ds_exists(global.characterDataMap, ds_type_map))
        _collected = scr_atr("specialItemsPool");
    
    var _has_collected = !__is_undefined(_collected) && is_numeric(_collected) && ds_exists(_collected, ds_type_list);
    var _keys = ds_map_keys_to_array(global.consum_stat_data);
    
    for (var _i = 0; _i < array_length(_keys); _i++)
    {
        var _item_id = _keys[_i];
        
        if (_item_id == "bounty_cache")
            continue;
        
        var _item_data = ds_map_find_value(global.consum_stat_data, _item_id);
        
        if (!is_numeric(_item_data) || !ds_exists(_item_data, ds_type_map))
            continue;
        
        var _cat = ds_map_find_value_ext(_item_data, "Cat", "");
        var _subcat = ds_map_find_value_ext(_item_data, "Subcat", "");
        var _object = asset_get_index("o_inv_" + _item_id);
        
        if (_cat != "treasure" || _subcat == "quest" || !object_exists(_object))
            continue;
        
        array_push(_all, _item_id);
        
        if (!_has_collected || ds_list_find_index(_collected, _item_id) == -1)
            array_push(_missing, _item_id);
    }
    
    return [_all, _missing];
}
