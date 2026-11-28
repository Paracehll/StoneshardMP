function scr_loot_consum_category(arg0, arg1 = false, arg2 = false)
{
    var size = ds_map_size(global.consum_stat_data);
    var _key = ds_map_find_first(global.consum_stat_data);
    var _prefix = "o_loot_";
    
    if (arg1)
        _prefix = "o_inv_";
    
    var _loot_array = [];
    
    for (var i = 0; i < size; i++)
    {
        var _data = ds_map_find_value(global.consum_stat_data, _key);
        
        if (ds_map_find_value(_data, "Cat") == arg0 || ds_map_find_value(_data, "Subcat") == arg0)
            array_push(_loot_array, __asset_get_index(_prefix + _key));
        
        _key = ds_map_find_next(global.consum_stat_data, _key);
    }
    
    if (arg2)
    {
        var _size = array_length(_loot_array);
        
        if (_size > 0)
            return _loot_array[irandom(_size - 1)];
    }
    
    return _loot_array;
}
