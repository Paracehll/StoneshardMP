function scr_village_get_contracts_name(arg0, arg1)
{
    var _contracts_name_array = [];
    var _dungeon_list = scr_globaltile_get("linked_dungeons", arg0, arg1);
    
    if (_dungeon_list != -4)
    {
        var _size = ds_list_size(_dungeon_list);
        
        for (var k = 0; k < _size; k++)
        {
            var _x = string_extract(ds_list_find_value(_dungeon_list, k), "_", 0);
            var _y = string_extract(ds_list_find_value(_dungeon_list, k), "_", 1);
            
            if (scr_globaltile_dungeon_get("has_contract", _x, _y))
            {
                var _dungeon = scr_globaltile_get("dungeon", _x, _y);
                var _dungeon_contract = ds_map_find_value(_dungeon, "contract_map");
                
                if (!__is_undefined(_dungeon_contract))
                    _dungeon_contract = scr_contract_get_map(_dungeon_contract);
                
                if (_dungeon_contract)
                {
                    var _contract_id = ds_map_find_value(_dungeon_contract, "contract_id");
                    var _contract_name = scr_contract_find_text(_contract_id, 1);
                    array_push(_contracts_name_array, _contract_name);
                }
            }
        }
    }
    
    return _contracts_name_array;
}
