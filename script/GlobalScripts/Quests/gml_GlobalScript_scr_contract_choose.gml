function scr_contract_choose(arg0, arg1 = "all", arg2 = false)
{
    var list = global.contractsDatabaseList;
    var list_size = ds_list_size(list);
    var _array = [];
    
    for (var i = 0; i < list_size; i++)
    {
        var _map = ds_list_find_value(list, i);
        var _map_village = scr_contract_get_info(_map, "Village_Type", true);
        var _dungeon_faction = scr_contract_get_info(_map, "Faction", true);
        var _is_generate = ds_map_find_value(_map, "isGenerate");
        var _is_CD = ds_map_find_value(_map, "CD");
        var _check_village = _map_village == "all" || _map_village == arg1;
        
        if (!_check_village)
        {
            if (string_count(",", _map_village))
            {
                var _map_village_array = string_split_custom(_map_village, ",");
                var _size = array_length(_map_village_array);
                
                for (var j = 0; j < _size; j++)
                {
                    if (_map_village_array[j] == arg1)
                    {
                        _check_village = true;
                        break;
                    }
                }
            }
        }
        
        if (!arg2)
            ds_map_set(_map, "CD", _is_CD);
        
        if (scr_contract_get_info(_map, "Can_Generate", true) != "0" && ds_map_find_value_ext(_map, "can_generate", 1))
        {
            if (_check_village && _dungeon_faction == arg0 && !_is_generate && !_is_CD)
                array_push(_array, _map);
        }
    }
    
    var _len = array_length(_array);
    
    if (_len > 0)
        return _array[irandom(_len - 1)];
    else
        return -4;
    
    return -4;
}
