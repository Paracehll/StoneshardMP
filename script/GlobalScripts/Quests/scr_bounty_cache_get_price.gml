function scr_bounty_cache_get_price()
{
    var _level = clamp(round(argument[0]), 1, 6);
    var _total = 0;
    var _count = 0;
    
    if (_level <= 5)
    {
        var _tables = [global.weapons_csv, global.armor_csv];
        
        for (var _table_index = 0; _table_index < array_length(_tables); _table_index++)
        {
            var _table = _tables[_table_index];
            var _rows = array_height_2d(_table);
            
            for (var _row = 0; _row < _rows; _row++)
            {
                var _tier = string_to_real(string(scr_csv_colum_parse("Tier", _row, _table)));
                var _price = string_to_real(string(scr_csv_colum_parse("Price", _row, _table)));
                
                if (_tier == _level && _price > 0)
                {
                    _total += _price;
                    _count++;
                }
            }
        }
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
        var _price = ds_map_find_value_ext(_item_data, "Price", 0);
        var _object = asset_get_index("o_inv_" + _item_id);
        var _eligible = _subcat != "quest" && object_exists(_object) && _price > 0;
        
        if (_level == 6)
            _eligible = _eligible && _cat == "treasure";
        else
            _eligible = _eligible && _cat != "treasure" && _tier == _level;
        
        if (_eligible)
        {
            _total += _price;
            _count++;
        }
    }
    
    var _fallback = [750, 1800, 4000, 8000, 16000, 30000];
    var _average = (_count > 0) ? (_total / _count) : _fallback[_level - 1];
    
    if (_level == 6)
        return max(50000, round(_average * 5));
    
    return max(1, round(_average * 1.2));
}
