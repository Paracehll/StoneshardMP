function scr_contract_check_trophy(arg0 = undefined)
{
    if (__is_undefined(arg0) && instance_exists(o_dialogue))
        arg0 = o_dialogue.contract_current;
    
    var _dungeon_contract_id = scr_contract_get_dungeon_info(arg0, "contract_map");
    
    with (o_inv_trophy_parent)
    {
        var _contract_index = ds_map_find_value_ext(data, "contract_map", -1);
        
        if (_contract_index != -1)
        {
            if (_contract_index == _dungeon_contract_id)
                return true;
        }
    }
    
    return scr_contract_find_trophy_backpack(_dungeon_contract_id);
}

function scr_contract_delete_trophy(arg0 = undefined)
{
    if (__is_undefined(arg0) && instance_exists(o_dialogue))
        arg0 = o_dialogue.contract_current;
    
    var _dungeon_contract_id = scr_contract_get_dungeon_info(arg0, "contract_map");
    
    with (o_inv_trophy_parent)
    {
        var _contract_index = ds_map_find_value_ext(data, "contract_map", -1);
        
        if (_contract_index != -1 && _contract_index == _dungeon_contract_id)
        {
            scr_perkTriggerCall(UnknownEnum.Value_9, object_index);
            instance_destroy();
            return true;
        }
    }
    
    return scr_contract_find_trophy_backpack(_dungeon_contract_id, true);
}

function scr_contract_check_trophy_remote_dungeon()
{
    if (!instance_exists(o_dialogue))
        return false;
    
    with (o_dialogue)
    {
        if (instance_is(owner, 4563))
        {
            var _role = owner.occupation;
            
            if (!(_role == "elder" || _role == "wigmar" || _role == "officer" || _role == "guard_sergeant" || _role == "captain" || _role == "official" || _role == "master"))
                return false;
        }
    }
    
    var _item = -4;
    
    with (o_inv_trophy_parent)
    {
        if (__is_undefined(data))
            continue;
        
        var _xy = ds_map_find_value(data, "dungeon_location");
        var _contract = ds_map_find_value(data, "contract_map");
        print_i(_xy, _contract);
        
        if (is_string(_xy) && (__is_undefined(_contract) || _contract == -4))
        {
            var _x = real(string_extract(_xy, "_", 0));
            var _y = real(string_extract(_xy, "_", 1));
            var _name = scr_globaltile_dungeon_get("dungeon_name", _x, _y);
            scr_dialogue_set_text_variable("trophyRemoteReward_pc", "dungeon_name", _name);
            _item = id;
            break;
        }
    }
    
    if (_item != -4)
    {
        with (o_dialogue)
        {
            if (instance_exists(item))
                return false;
            
            item = _item;
        }
        
        return true;
    }
    
    return scr_contract_find_trophy_backpack(-4, false, true);
}

function scr_contract_delete_trophy_remote_dungeon()
{
    with (o_dialogue)
    {
        if (!instance_exists(item) && !item_in_backpack)
            break;
        
        var _rep_amount = 100;
        var _x = global.playerGridX;
        var _y = global.playerGridY;
        var _fraction = scr_globaltile_get("Fraction", _x, _y);
        var _array_village_coordinate = scr_addReputationAllVillages(_fraction, _rep_amount, 6000, 0, -4, false);
        var _array_village_coordinate_length = array_length(_array_village_coordinate);
        
        for (var i = 0; i < _array_village_coordinate_length; i += 2)
        {
            var _px = _array_village_coordinate[i];
            var _py = _array_village_coordinate[i + 1];
            var _location_title_key = scr_globaltile_get("Location", _px, _py);
            var _log = scr_settlementReputationLogCreate("trophy", _rep_amount, _location_title_key, "N/A", -4);
            scr_globaltile_reputation_log(_log, _px, _py);
        }
        
        scr_reward_ext(200, false);
        
        if (item_in_backpack)
            scr_perkTriggerCall(UnknownEnum.Value_9, item);
        else
            scr_perkTriggerCall(UnknownEnum.Value_9, item.object_index);
        
        if (!item_in_backpack)
            instance_destroy(item);
        else
            scr_contract_find_trophy_backpack(-4, true, true);
    }
}

function scr_contract_find_trophy_backpack(arg0, arg1 = false, arg2 = false)
{
    with (c_inv_moneybag)
    {
        var _loot_list = ds_map_find_value(data, "lootList");
        var _loot_list_size = ds_list_size(_loot_list);
        var i = _loot_list_size - 1;
        
        while (i >= 0)
        {
            var _loot = ds_list_find_value(_loot_list, i);
            var _data = ds_list_find_value(_loot, 1);
            
            if (arg0 == -4 || ds_map_find_value_ext(_data, "contract_map", -1) == arg0)
            {
                var _id = ds_map_find_value_ext(_data, "idName", -1);
                var _object_index = __asset_get_index("o_inv_" + string(_id));
                
                if (_object_index != -1 && object_is_ancestor(_object_index, o_inv_trophy_parent))
                {
                    if (arg2)
                    {
                        var _xy = ds_map_find_value(_data, "dungeon_location");
                        var _contract = ds_map_find_value(_data, "contract_map");
                        
                        if (is_string(_xy) && (__is_undefined(_contract) || _contract == -4))
                        {
                            if (!arg1)
                            {
                                var _x = real(string_extract(_xy, "_", 0));
                                var _y = real(string_extract(_xy, "_", 1));
                                var _name = scr_globaltile_dungeon_get("dungeon_name", _x, _y);
                                scr_dialogue_set_text_variable("trophyRemoteReward_pc", "dungeon_name", _name);
                                
                                with (o_dialogue)
                                {
                                    item = _object_index;
                                    item_in_backpack = true;
                                }
                                
                                return true;
                            }
                            else
                            {
                                scr_perkTriggerCall(UnknownEnum.Value_9, _object_index);
                                _loot = __dsDebuggerListDestroy(_loot);
                                ds_list_delete(_loot_list, i);
                                return true;
                            }
                        }
                    }
                    else if (!arg1)
                    {
                        return true;
                    }
                    else
                    {
                        scr_perkTriggerCall(UnknownEnum.Value_9, _object_index);
                        _loot = __dsDebuggerListDestroy(_loot);
                        ds_list_delete(_loot_list, i);
                        return true;
                    }
                }
            }
            
            i--;
        }
    }
    
    return false;
}

enum UnknownEnum
{
    Value_9 = 9
}
