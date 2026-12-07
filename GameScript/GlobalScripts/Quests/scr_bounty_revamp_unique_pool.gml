function scr_bounty_revamp_unique_pool()
{
    var _all = [];
    var _missing = [];
    var _level = round(argument[0]);
    
    if (_level < 3 || _level > 5 || !variable_global_exists("weapons_csv") || !variable_global_exists("armor_csv") || !variable_global_exists("weapons_stat"))
        return [_all, _missing];
    
    if (!is_array(global.weapons_csv) || !is_array(global.armor_csv) || !is_numeric(global.weapons_stat) || !ds_exists(global.weapons_stat, ds_type_map))
        return [_all, _missing];
    
    var _collected = undefined;
    
    if (variable_global_exists("characterDataMap") && is_numeric(global.characterDataMap) && ds_exists(global.characterDataMap, ds_type_map))
        _collected = scr_atr("specialItemsPool");
    
    var _has_collected = !__is_undefined(_collected) && is_numeric(_collected) && ds_exists(_collected, ds_type_list);
    var _tables = [global.weapons_csv, global.armor_csv];
    
    for (var _table_index = 0; _table_index < array_length(_tables); _table_index++)
    {
        var _table = _tables[_table_index];
        var _rows = array_height_2d(_table);
        
        for (var _row = 0; _row < _rows; _row++)
        {
            var _tier = string_to_real(string(scr_csv_colum_parse("Tier", _row, _table)));
            
            if (_tier != _level || scr_csv_colum_parse("rarity", _row, _table) != "Unique")
                continue;
            
            var _tags = string_split_custom(string(scr_csv_colum_parse("tags", _row, _table)), " ");
            var _has_unique_tag = false;
            var _restricted = false;
            
            for (var _tag_index = 0; _tag_index < array_length(_tags); _tag_index++)
            {
                if (_tags[_tag_index] == "unique")
                    _has_unique_tag = true;
                
                if (_tags[_tag_index] == "special" || _tags[_tag_index] == "WIP")
                    _restricted = true;
            }
            
            if (!_has_unique_tag || _restricted)
                continue;
            
            var _name = _table[_row][0];
            
            if (!scr_inventory_check_weapon_number(_name))
                continue;
            
            array_push(_all, _name);
            
            if (!_has_collected || ds_list_find_index(_collected, _name) == -1)
                array_push(_missing, _name);
        }
    }
    
    return [_all, _missing];
}
