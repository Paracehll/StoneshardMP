function scr_bounty_cache_find_consum()
{
    var _level = clamp(round(argument[0]), 1, 6);
    var _candidates = [];
    
    if (_level == 6)
    {
        var _pool_fn = asset_get_index("scr_bounty_revamp_artifact_pool");
        
        if (_pool_fn == -1)
            return "";
        
        var _pool = script_execute(_pool_fn);
        _candidates = (array_length(_pool[1]) > 0) ? _pool[1] : _pool[0];
        return (array_length(_candidates) > 0) ? _candidates[irandom(array_length(_candidates) - 1)] : "";
    }
    
    var _keys = ds_map_keys_to_array(global.consum_stat_data);
    
    for (var _i = 0; _i < array_length(_keys); _i++)
    {
        var _item_id = _keys[_i];
        
        if (_item_id == "bounty_cache")
            continue;
        
        var _item_data = ds_map_find_value(global.consum_stat_data, _item_id);
        
        if (!ds_exists(_item_data, ds_type_map))
            continue;
        
        var _cat = ds_map_find_value_ext(_item_data, "Cat", "");
        var _subcat = ds_map_find_value_ext(_item_data, "Subcat", "");
        var _tier = ds_map_find_value_ext(_item_data, "tier", 0);
        var _tags = ds_map_find_value_ext(_item_data, "tags", "");
        var _object = asset_get_index("o_inv_" + _item_id);
        
        if (_subcat == "quest" || !object_exists(_object))
            continue;
        
        if (_tier == _level && _cat != "treasure" && _tags != "special" && _tags != "special exc")
            array_push(_candidates, _item_id);
    }
    
    if (array_length(_candidates) > 0)
        return _candidates[irandom(array_length(_candidates) - 1)];
    
    return "";
}
