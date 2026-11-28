function scr_find_weapon(arg0, arg1, arg2 = -4)
{
    var _weapon_array = [];
    var _keys_array = ds_map_keys_to_array(global.weapons_stat);
    var _size = array_length(_keys_array);
    
    for (var i = 0; i < _size; i++)
    {
        var _item_id = _keys_array[i];
        var _item_data = ds_map_find_value(global.weapons_stat, _item_id);
        var _item_slot = ds_map_find_value(_item_data, "Slot");
        
        if (arg0 == _item_slot)
        {
            var _item_tier = ds_map_find_value(_item_data, "Tier");
            
            if (arg2 == -4 || _item_tier == 0 || (_item_tier >= arg2[0] && _item_tier <= arg2[1]))
            {
                var _item_tags = ds_map_find_value(_item_data, "tags");
                
                if (ds_list_find_index(scr_atr("specialItemsPool"), _item_id) == -1)
                {
                    if (scr_weapon_tags_compare(string_split_custom(_item_tags, " "), arg1))
                        array_push(_weapon_array, _item_id);
                }
            }
        }
    }
    
    var _array_size = array_length(_weapon_array);
    
    if (_array_size == 0)
        return -4;
    else
        return _weapon_array[irandom(_array_size - 1)];
}
