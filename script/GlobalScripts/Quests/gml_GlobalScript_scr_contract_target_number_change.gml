function scr_contract_target_number_change(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    if (variable_global_exists("__smh_scr_contract_target_number_change"))
    {
        if (global.__smh_scr_contract_target_number_change)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_contract_target_number_change", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg3 == undefined)
        arg3 = true;
    
    if (arg4 == undefined)
        arg4 = false;
    
    if (arg6 == undefined)
        arg6 = -4;
    
    var _target_list = ds_map_find_value(arg0, "Targets");
    var _target_list_size = ds_list_size(_target_list) - 1;
    var _dungeonID = scr_globaltile_dungeon_get("id");
    var _is_string_object = is_string(arg1);
    
    for (var i = 0; i < _target_list_size; i++)
    {
        var _first_task = ds_list_find_value(_target_list, 0);
        
        if (!arg4 || ds_list_find_value(_first_task, 0) == _dungeonID)
        {
            var _task = ds_list_find_value(_target_list, i);
            var _size = ds_list_size(_task);
            
            for (var j = 0; j < _size; j += 6)
            {
                var _object_in_list = ds_list_find_value(_task, j);
                var check_object = false;
                
                if (arg3)
                {
                    if (_object_in_list == "Clean" && arg5 == "Clean")
                    {
                        check_object = true;
                    }
                    else if (_object_in_list == "enemy" && arg5 == "Delete_enemy")
                    {
                        if (arg1.spawn_type != "Boss")
                            check_object = ds_map_find_value(arg1.data, "is_quest_item");
                    }
                    else if (arg1 != -4)
                    {
                        var _find_object = arg1;
                        var _dungeon_contact_map = scr_contract_get_dungeon_info(arg0, "contract_map");
                        
                        if (arg6 == -4 || ds_map_find_value(arg6, "contract_map") == _dungeon_contact_map)
                            check_object = _find_object == _object_in_list;
                        
                        if (!_is_string_object && !check_object)
                        {
                            var _contract_is_equal = true;
                            
                            if (arg5 == "Delete" || arg5 == "Create" || (arg5 == "Save_NPC" && ds_list_find_value(_task, 0) == "contract_seal"))
                            {
                                var _map = scr_contract_get_map(_dungeon_contact_map);
                                var _npc = ds_map_find_value_ext(_map, "Save_NPC", -4);
                                var _is_quest_item = false;
                                
                                if (_npc != -4)
                                {
                                    if (object_get_name(_find_object.object_index) == _npc)
                                    {
                                        ds_map_set(_map, "target_has_saved", 1);
                                        _is_quest_item = true;
                                    }
                                }
                                
                                var _item_count = ds_map_find_value_ext(_map, "target_has_saved", 0);
                                
                                with (o_inv_slot)
                                {
                                    if (ds_map_find_value(data, "is_quest_item") && _dungeon_contact_map == ds_map_find_value(data, "contract_map"))
                                    {
                                        if (_object_in_list == ds_map_find_value(data, "idName"))
                                        {
                                            _is_quest_item = true;
                                            
                                            if (!slotDestroyed)
                                                _item_count++;
                                        }
                                    }
                                }
                                
                                with (c_inv_moneybag)
                                {
                                    if (!is_open)
                                    {
                                        var _loot_list = ds_map_find_value(data, "lootList");
                                        _size = ds_list_size(_loot_list);
                                        
                                        for (var k = 0; k < _size; k++)
                                        {
                                            var _loot = ds_list_find_value(_loot_list, k);
                                            arg6 = ds_list_find_value(_loot, 1);
                                            
                                            if (ds_map_find_value(arg6, "is_quest_item") && _dungeon_contact_map == ds_map_find_value(arg6, "contract_map"))
                                            {
                                                if (_object_in_list == ds_map_find_value(arg6, "idName"))
                                                {
                                                    _is_quest_item = true;
                                                    
                                                    if (!slotDestroyed)
                                                        _item_count++;
                                                }
                                            }
                                        }
                                    }
                                }
                                
                                if (_is_quest_item)
                                {
                                    arg2 = _item_count;
                                    var _task_current_value = ds_list_find_value(_task, j + 1);
                                    var _task_target_value = ds_list_find_value(_task, j + 2);
                                    ds_list_set(_task, j + 1, arg2);
                                    
                                    if (ds_map_find_value(arg0, "isTaken") && arg2 < _task_current_value)
                                        scr_journalDiaryUpdate(arg0);
                                    
                                    var _complete = arg2 >= _task_target_value;
                                    
                                    if (_complete)
                                    {
                                        ds_list_set(_task, j + 4, true);
                                    }
                                    else
                                    {
                                        ds_list_set(_task, j + 4, -1);
                                        ds_list_set(_task, j + 5, string(global.playerGridX) + "/" + string(global.playerGridY));
                                    }
                                    
                                    return true;
                                }
                            }
                            else
                            {
                                _find_object = ds_map_find_value(arg1.data, "idName");
                                check_object = _find_object == _object_in_list;
                                
                                if (!check_object)
                                {
                                    var _asset_in_list = __asset_get_index(_object_in_list);
                                    _find_object = arg1.object_index;
                                    check_object = _find_object == _asset_in_list || object_is_ancestor(_find_object, _asset_in_list);
                                }
                            }
                        }
                    }
                }
                else
                {
                    check_object = _object_in_list == _dungeonID;
                }
                
                if (check_object)
                {
                    var _task_current_value = ds_list_find_value(_task, j + 1);
                    var _task_target_value = ds_list_find_value(_task, j + 2);
                    
                    if (arg2 >= 1)
                    {
                        if (arg5 == "Save_NPC")
                        {
                            var _task_is_complete = false;
                            
                            with (arg1)
                            {
                                if (!scr_instance_exists_in_list(1913))
                                    scr_effect_create(1913, -1, id, id);
                                else
                                    _task_is_complete = true;
                            }
                            
                            if (_task_is_complete)
                                continue;
                        }
                        else if (arg5 == "Save_NPC_Surface" && i < 2)
                        {
                            continue;
                        }
                        
                        ds_list_set(_task, j + 1, ds_list_find_value(_task, j + 1) + arg2);
                    }
                    else if (_task_current_value != 0 && arg2 <= -1)
                    {
                        ds_list_set(_task, j + 1, max(_task_current_value - arg2, 0));
                        ds_list_set(_task, j + 4, -1);
                        
                        if (ds_map_find_value(arg0, "isTaken"))
                            scr_journalDiaryUpdate(arg0);
                    }
                    
                    var _complete = ds_list_find_value(_task, j + 1) >= _task_target_value;
                    
                    if (_complete)
                        ds_list_set(_task, j + 4, true);
                    else
                        ds_list_set(_task, j + 5, string(global.playerGridX) + "/" + string(global.playerGridY));
                    
                    return true;
                }
            }
        }
        else
        {
            return false;
        }
    }
}
