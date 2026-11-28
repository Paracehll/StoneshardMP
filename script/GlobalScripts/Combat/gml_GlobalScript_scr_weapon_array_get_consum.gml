function scr_weapon_array_get_consum(arg0, arg1, arg2 = true, arg3 = -4)
{
    var _consum_array = [];
    var _keys_array = ds_map_keys_to_array(global.consum_stat_data);
    var _size = array_length(_keys_array);
    
    for (var i = 0; i < _size; i++)
    {
        var _item_id = _keys_array[i];
        var _item_data = ds_map_find_value(global.consum_stat_data, _item_id);
        var _item_category = ds_map_find_value(_item_data, "Cat");
        var _item_subcategory = ds_map_find_value(_item_data, "Subcat");
        
        if (_item_subcategory != "quest" && (arg2 || string_count("_rot", _item_id) == 0))
        {
            if (_item_category == arg0 || _item_subcategory == arg0 || string_count(_item_category, arg0) != 0 || (_item_subcategory != "" && string_count(_item_subcategory, arg0) != 0))
            {
                var _item_tier = ds_map_find_value(_item_data, "tier");
                
                if (arg3 == -4 || _item_tier == 0 || (_item_tier >= arg3[0] && _item_tier <= arg3[1]))
                {
                    var _item_tags = ds_map_find_value(_item_data, "tags");
                    
                    if (_item_tags != "special" && _item_tags != "special exc")
                    {
                        if (ds_list_find_index(scr_atr("specialItemsPool"), _item_id) == -1)
                        {
                            if (_item_tags == "" || __is_undefined(_item_tags) || arg1 == "")
                                array_push(_consum_array, _item_id);
                            else if (scr_weapon_tags_compare(string_split_custom(_item_tags, " "), arg1))
                                array_push(_consum_array, _item_id);
                        }
                    }
                }
            }
        }
    }
    
    var _array_size = array_length(_consum_array);
    
    if (_array_size == 0)
        return -4;
    else
        return _consum_array[irandom(_array_size - 1)];
}
