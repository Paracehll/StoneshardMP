if (can_give_contract)
{
    __dsDebuggerListClear(contract_list);
    
    if (!(0 || global.playerGridX == -4))
    {
        var _dungeon_list = scr_globaltile_get("linked_dungeons", village_xy[0], village_xy[1]);
        var _size = ds_list_size(_dungeon_list);
        
        for (var k = 0; k < _size; k++)
        {
            var _x = string_extract(ds_list_find_value(_dungeon_list, k), "_", 0);
            var _y = string_extract(ds_list_find_value(_dungeon_list, k), "_", 1);
            var _dungeon = scr_globaltile_get("dungeon", _x, _y);
            var _dungeon_contract = ds_map_find_value(_dungeon, "contract_map");
            
            if (!__is_undefined(_dungeon_contract))
                _dungeon_contract = scr_contract_get_map(_dungeon_contract);
            
            if (_dungeon_contract)
            {
                var _contract_map = _dungeon_contract;
                
                if (!ds_map_find_value(_contract_map, "Refresh") && ds_map_find_value(_contract_map, "isActive"))
                {
                    var _contract_index = scr_contract_get_index(_contract_map);
                    
                    if (ds_list_find_index(contract_list, _contract_index) < 0)
                    {
                        ds_map_replace(_contract_map, "Contract_NPC", object_get_name(object_index));
                        ds_map_replace(_contract_map, "Village_Name_Index", village_index);
                        ds_list_add(contract_list, _contract_index);
                    }
                }
            }
            
            if (!scr_globaltile_dungeon_get("IsSpecial", _x, _y) && !scr_globaltile_dungeon_get("has_contract", _x, _y) && scr_globaltile_dungeon_get("dungeon_is_open", _x, _y))
            {
                scr_globaltile_dungeon_set("dungeon_is_open", false, _x, _y);
                scr_dungeon_reset_time(_x, _y);
            }
        }
        
        scr_globaltile_dungeon_special_set_reset();
        scr_contract_sort(contract_list, "Dungeon_Danger");
    }
}

event_inherited();

if (scr_globaltile_situation_exists("pest"))
{
    if (!is_simple && state != "KO" && state != "transition" && global.floor_counter == 0)
    {
        if (!scr_instance_exists_in_list(5951))
        {
            with (scr_effect_create(5951, 1, id, id))
                have_duration = false;
        }
    }
}
else
{
    with (scr_instance_exists_in_list(5951))
        instance_destroy();
}
