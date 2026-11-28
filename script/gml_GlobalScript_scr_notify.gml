function scr_notify(arg0)
{
    if (instance_exists(o_diary))
    {
        var _is_change_true = false;
        var _change_number = 0;
        var _check_all = true;
        var _is_quest = false;
        var _id = id;
        var _check_dungeon_id = false;
        var _item_data = -4;
        
        with (o_time_controller)
            change_contract_map = -4;
        
        switch (arg0)
        {
            case "Delete":
            case "Create":
                _change_number = 1;
                _is_quest = ds_map_find_value(data, "is_quest_item");
                
                if (!_is_quest && object_is_ancestor(object_index, c_inv_moneybag))
                {
                    var _loot_list = ds_map_find_value(data, "lootList");
                    var _size = ds_list_size(_loot_list);
                    
                    for (var k = 0; k < _size; k++)
                    {
                        var _loot = ds_list_find_value(_loot_list, k);
                        _item_data = ds_list_find_value(_loot, 1);
                        
                        if (ds_map_find_value(_item_data, "is_quest_item"))
                        {
                            _is_quest = true;
                            break;
                        }
                    }
                }
                
                if (item_retrieval_quest != -4)
                    scr_questItemRetrievalUpdateInfo();
                
                break;
            
            case "Delete_enemy":
            case "Delete_Stuff":
                _change_number = 1;
                _is_quest = ds_map_find_value(data, "is_quest_item");
                _check_dungeon_id = true;
                break;
            
            case "Clean":
                _change_number = 1;
                _check_dungeon_id = true;
                _is_quest = true;
                _id = -4;
                break;
            
            case "Save_NPC":
                _change_number = 1;
                _is_quest = scr_npc_get_global_info("is_quest");
                break;
            
            case "Save_NPC_Surface":
                _change_number = 1;
                _is_quest = scr_npc_get_global_info("is_quest");
                break;
            
            case "Enter":
                _is_quest = true;
                _change_number = 1;
                _check_all = false;
                break;
            
            case "Contract_Test":
                _is_quest = true;
                _change_number = 1;
                _check_all = false;
                break;
        }
        
        if (_is_quest)
        {
            if (global.contract_test_number && arg0 == "Contract_Test")
            {
                with (o_time_controller)
                {
                    var _contract_map = scr_contract_get_map(global.contract_test_number);
                    
                    if (scr_contract_target_number_change(_contract_map, _id, _change_number, _check_all, false, arg0, _item_data))
                    {
                        _is_change_true = true;
                        change_contract_map = _contract_map;
                    }
                }
            }
            else
            {
                var _contractMap = scr_globaltile_dungeon_get("contract_map");
                
                if (_contractMap >= 0)
                {
                    var _contract_map = scr_contract_get_map(_contractMap);
                    
                    if (scr_contract_target_number_change(_contract_map, _id, _change_number, _check_all, _check_dungeon_id, arg0, _item_data))
                    {
                        _is_change_true = true;
                        
                        with (o_time_controller)
                            change_contract_map = _contract_map;
                    }
                }
                
                if (!_is_change_true)
                {
                    with (o_time_controller)
                    {
                        if (ds_exists(contract_list, ds_type_list))
                        {
                            var _size = ds_list_size(contract_list);
                            
                            for (var i = 0; i < _size; i++)
                            {
                                var _contract_map = ds_list_find_value(contract_list, i);
                                
                                if (ds_map_find_value(_contract_map, "isGenerate"))
                                {
                                    if (scr_contract_target_number_change(_contract_map, _id, _change_number, _check_all, _check_dungeon_id, arg0, _item_data))
                                    {
                                        _is_change_true = true;
                                        change_contract_map = _contract_map;
                                        break;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        else if (arg0 == "Delete_enemy")
        {
            scr_villagePanicPreOff();
        }
        
        if (_is_change_true)
        {
            with (o_time_controller)
                event_user(2);
        }
    }
}
