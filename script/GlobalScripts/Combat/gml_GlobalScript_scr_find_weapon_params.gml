function scr_find_weapon_params()
{
    var list = __dsDebuggerListCreate();
    var material = "all";
    var tags = "aldor common";
    var _check_repeat = false;
    var _table = "all";
    var _type = argument[2];
    var _all_type = false;
    
    if (argument_count > 3)
        material = argument[3];
    
    if (argument_count > 4)
        tags = argument[4];
    
    if (argument_count > 5)
        _check_repeat = argument[5];
    
    if (argument_count > 6)
        _table = argument[6];
    
    if (argument_count > 7)
        _all_type = argument[7];
    
    if (_table == "all" || _table == "weapon")
    {
        var _weapon_array = global.weapons_csv;
        var _size = array_height_2d(_weapon_array);
        
        for (var i = 0; i < _size; i++)
        {
            var _weapon_lvl = string_to_real(scr_csv_colum_parse("Tier", i, _weapon_array));
            
            if (_weapon_lvl >= argument[0] && _weapon_lvl <= argument[1])
            {
                if (scr_material_compare(string(scr_csv_colum_parse("Mat", i, _weapon_array)), material))
                {
                    if (scr_weapon_tags_compare(string_split_custom(scr_csv_colum_parse("tags", i, _weapon_array), " "), tags))
                    {
                        var _value = _weapon_array[i][0];
                        
                        if (argument_count >= 3)
                        {
                            if (scr_csv_colum_parse("Slot", i, _weapon_array) == _type || _all_type)
                            {
                                if (ds_list_find_index(global.item_buffer, _value) < 0 || !_check_repeat)
                                    ds_list_add(list, _value);
                            }
                        }
                        else if (ds_list_find_index(global.item_buffer, _value) < 0 || !_check_repeat)
                        {
                            ds_list_add(list, _value);
                        }
                    }
                }
            }
        }
    }
    
    if (_table == "all" || _table == "armor")
    {
        var _armor_array = global.armor_csv;
        var _size = array_height_2d(_armor_array);
        
        for (var i = 0; i < _size; i++)
        {
            var _weapon_lvl = string_to_real(scr_csv_colum_parse("Tier", i, _armor_array));
            
            if (_weapon_lvl >= argument[0] && _weapon_lvl <= argument[1])
            {
                if (scr_material_compare(string(scr_csv_colum_parse("Mat", i, _armor_array)), material))
                {
                    var _tags_parse = scr_csv_colum_parse("tags", i, _armor_array);
                    
                    if (scr_weapon_tags_compare(string_split_custom(_tags_parse, " "), tags))
                    {
                        var _value = _armor_array[i][0];
                        
                        if (argument_count >= 3)
                        {
                            var _table_type = scr_csv_colum_parse("Slot", i, _armor_array);
                            
                            if (_table_type == _type || (_all_type && _table_type != "Ring" && _table_type != "Amulet"))
                            {
                                if (ds_list_find_index(global.item_buffer, _value) < 0 || !_check_repeat)
                                    ds_list_add(list, _value);
                            }
                        }
                        else if (ds_list_find_index(global.item_buffer, _value) < 0 || !_check_repeat)
                        {
                            ds_list_add(list, _value);
                        }
                    }
                }
            }
        }
    }
    
    ds_list_shuffle(list);
    var value = ds_list_find_value(list, 0);
    list = __dsDebuggerListDestroy(list);
    
    if (_check_repeat)
        ds_list_add(global.item_buffer, value);
    
    return value;
}
