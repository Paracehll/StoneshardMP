function scr_contract_delete(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    if (variable_global_exists("__smh_scr_contract_delete"))
    {
        if (global.__smh_scr_contract_delete)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_contract_delete", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = true;
    
    if (arg2 == undefined)
        arg2 = false;
    
    if (arg3 == undefined)
        arg3 = true;
    
    if (arg4 == undefined)
        arg4 = true;
    
    if (arg5 == undefined)
        arg5 = false;
    
    if (arg6 == undefined)
        arg6 = false;
    
    var _contract_index = scr_contract_get_index(arg0);
    var _xy = ds_map_find_value(arg0, "Village_xy");
    var _dungeon_xy = ds_map_find_value(arg0, "Dungeon_Coordinate");
    var _dungeon_x = real(string_extract(_dungeon_xy, "/", 0));
    var _dungeon_y = real(string_extract(_dungeon_xy, "/", 1));
    var _dungeon_type = scr_globaltile_dungeon_get("dungeon_type", _dungeon_x, _dungeon_y);
    var _village_index = ds_map_find_value(arg0, "Village_Name_Index");
    var _situation_data_key = "";
    var _change_reputation = true;
    var _dungeon_reputation_mod = 0;
    var _villageRepValue = 0;
    var _village_aftermath_chance = scr_real(scr_contract_get_info(arg0, "Village_Aftermath", true));
    var _dungeon_tier = scr_globaltile_dungeon_get("dungeon_tier", _dungeon_x, _dungeon_y);
    var _is_emissar_contract = false;
    var _x, _y;
    
    if (_xy == "0/0")
    {
        _x = global.playerGridX;
        _y = global.playerGridY;
        _change_reputation = false;
    }
    else
    {
        _x = real(string_extract(_xy, "_", 0));
        _y = real(string_extract(_xy, "_", 1));
    }
    
    var _contract_count = scr_globaltile_get("Contract_Current_Count", _x, _y, 0) - 1;
    
    if (_contract_count < 0)
        _contract_count = 0;
    
    scr_globaltile_set("Contract_Current_Count", _contract_count, _x, _y);
    
    switch (_dungeon_type)
    {
        case "Bastion":
            _situation_data_key = "dangerousRoads";
            _dungeon_reputation_mod = scr_globaltile_modifier_get("Contract_Reputation_Gain_Bastion", _x, _y);
            break;
        
        case "Catacombs":
            _situation_data_key = "pest";
            _dungeon_reputation_mod = scr_globaltile_modifier_get("Contract_Reputation_Gain_Catacombs", _x, _y);
            break;
        
        case "Crypt":
            _situation_data_key = "nightmares";
            _dungeon_reputation_mod = scr_globaltile_modifier_get("Contract_Reputation_Gain_Crypt", _x, _y);
            break;
    }
    
    var _contract_npc = ds_map_find_value(arg0, "Contract_NPC");
    
    if (is_string(_contract_npc))
    {
        _contract_npc = __asset_get_index(_contract_npc);
        
        if (_contract_npc != -1)
        {
            with (_contract_npc)
                ds_list_delete(contract_list, ds_list_find_index(contract_list, _contract_index));
        }
    }
    
    scr_contract_quest_items_delete(arg0, arg1, arg2);
    var _rep_player_mod = 0;
    
    if (instance_exists(o_player))
        _rep_player_mod = o_player.ReputationGainContract;
    
    if (!__is_undefined(arg0))
    {
        scr_journalTaskDelete(ds_map_find_value(global.journalDataMap, "contractsList"), _contract_index);
        
        if (arg1)
        {
            var _player_lvl = 1;
            
            with (o_player)
                _player_lvl = LVL;
            
            if (!arg6)
            {
                scr_psy_change("MoraleSituational", 5 * (_dungeon_tier / (_player_lvl / 6)), "contract_complete");
                scr_psy_change("SanityLifestyle", 3 * (_dungeon_tier / (_player_lvl / 6)) * scr_psy_get("LifestyleSanityCoef", false, 1), "contract_complete");
            }
            
            ds_map_replace(arg0, "isComplete", 2);
            
            if (!arg2)
            {
                scr_skill_call_buff(6160, 5376);
                scr_journalTaskAdd(ds_map_find_value(global.journalDataMap, "tasksCompletedList"), _contract_index);
                scr_characterStatsUpdateAdd("contractsCompleted", 1);
                
                if (ds_map_find_value(arg0, "Save_NPC") == "o_npc_emissar_osbrook")
                {
                    scr_dialogue_complete("osbrook_emissar_is_save", true);
                    _is_emissar_contract = true;
                }
                
                _villageRepValue = string_to_real(scr_contract_get_info(arg0, "Contract_Reputation", true));
                var _mod_reputation = scr_globaltile_modifier_get("Contract_Reputation_Gain", _x, _y) + _rep_player_mod + _dungeon_reputation_mod + ds_map_find_value_ext(arg0, "Reputation_Reward", 0);
                
                if (scr_globaltile_situation_exists_type("negative", _x, _y))
                {
                    scr_characterStatsUpdateAdd("modifierDungeons", 1);
                    
                    if (scr_caravanUpgradeIsOpen("Rep"))
                        _mod_reputation += 50;
                }
                
                _villageRepValue *= ((100 + _mod_reputation) / 100);
                scr_steam_achivment("Aspiring_Mercenary");
                
                if (!steam_get_achievement("Reputable_Sellsword"))
                {
                    var _main_list = o_time_controller.contract_list;
                    var _contract_list_size = ds_list_size(_main_list);
                    var _complete_count = 0;
                    
                    for (var i = 0; i < _contract_list_size; i++)
                    {
                        if (ds_map_find_value(ds_list_find_value(_main_list, i), "isComplete") == 2)
                            _complete_count++;
                    }
                    
                    if (_complete_count >= 10)
                    {
                        scr_steam_achivment("Veteran_Hireling");
                        
                        if (_complete_count >= 20)
                            scr_steam_achivment("Reputable_Sellsword");
                    }
                }
            }
        }
        else
        {
            ds_map_replace(arg0, "isComplete", -1);
            
            if (!arg6)
                scr_psy_change("MoraleSituational", -10, "contract_fail");
            
            if (!arg2)
            {
                scr_journalTaskAdd(ds_map_find_value(global.journalDataMap, "tasksFailedList"), _contract_index);
                scr_characterStatsUpdateAdd("contractsFailed", 1);
                _villageRepValue = -string_to_real(scr_contract_get_info(arg0, "Contract_Reputation_Loss", true));
            }
        }
        
        scr_npc_contract_save(arg0);
        
        if (_change_reputation && !arg2)
        {
            var _add_rep_to_faction = scr_globaltile_reputation_perk_exists("commonCause", _x, _y);
            var _location_title_key = scr_globaltile_get("Location", _x, _y);
            var _log_type = arg1 ? "contract" : "contractFail";
            var _other_reputation_value = 0;
            _villageRepValue = scr_globaltile_reputation_calc(_villageRepValue);
            scr_globaltile_reputation_update(_villageRepValue, _x, _y);
            scr_globaltile_reputation_log(scr_settlementReputationLogCreate(_log_type, _villageRepValue, _location_title_key, "N/A", _contract_index), _x, _y);
            
            if (_add_rep_to_faction)
            {
                var _rep_percent = _dungeon_tier * 0.05;
                _other_reputation_value = math_round(_villageRepValue * _rep_percent);
                var _array_village_coordinate = scr_addReputationAllVillages("GrandMagistrate", _other_reputation_value, 6000, 0, _village_index, true);
                var _array_village_coordinate_length = array_length(_array_village_coordinate);
                
                for (var i = 0; i < _array_village_coordinate_length; i += 2)
                    scr_globaltile_reputation_log(scr_settlementReputationLogCreate(_log_type, _other_reputation_value, _location_title_key, "N/A", _contract_index), _array_village_coordinate[i], _array_village_coordinate[i + 1]);
            }
            
            var _brynn_rep = _other_reputation_value;
            
            if (scr_globaltile_reputation_perk_exists("magistrateForefront", _x, _y))
                _brynn_rep += _other_reputation_value;
            else if (scr_globaltile_reputation_perk_exists("underworldConnections1", _x, _y) || scr_globaltile_reputation_perk_exists("underworldConnections2", _x, _y))
                _brynn_rep = (_dungeon_tier > 1) ? math_round(_villageRepValue * _dungeon_tier * 0.05) : 0;
            
            _brynn_rep += ((ds_map_find_value_ext(arg0, "Reputation_Reward_Brynn", 0) * _villageRepValue) / 100);
            
            if (_brynn_rep > 0)
            {
                var _brynn_data = scr_glmap_getLocation("Brynn");
                var _brynn_x = _brynn_data.x;
                var _brynn_y = _brynn_data.y;
                _brynn_rep = math_round(_brynn_rep);
                scr_globaltile_reputation_update(_brynn_rep, _brynn_x, _brynn_y);
                scr_globaltile_reputation_log(scr_settlementReputationLogCreate(_log_type, _brynn_rep, _location_title_key, "N/A", _contract_index), _brynn_x, _brynn_y);
            }
        }
        
        ds_map_replace(arg0, "isGenerate", false);
        ds_map_replace(arg0, "isTaken", false);
        ds_map_replace(arg0, "isActive", false);
        ds_map_replace(arg0, "Contract_Progress", 0);
        var _position_index = ds_map_find_value(arg0, "Position");
        var _global_contract_map = ds_list_find_value(global.contractsDatabaseList, _position_index);
        ds_map_replace(_global_contract_map, "isGenerate", false);
        ds_map_replace(_global_contract_map, "isActive", false);
        
        if (_is_emissar_contract)
            ds_map_replace(_global_contract_map, "can_generate", false);
    }
    
    if (_change_reputation)
    {
        if (arg1 || arg5)
        {
            scr_globaltile_situations_connection_break(_dungeon_xy);
        }
        else if (_situation_data_key != "" && scr_chance_value(_village_aftermath_chance))
        {
            if (!scr_globaltile_situation_exists_type("negative", _x, _y) && !scr_globaltile_situation_queue_exists_type("negative", _x, _y))
            {
                var _situation_data_map = scr_settlementSituationCreate(_situation_data_key);
                
                if (_situation_data_map != -1)
                {
                    scr_settlementSituationConnectionSet(_situation_data_map, _dungeon_xy);
                    scr_globaltile_situations_queue_add(_situation_data_map, _x, _y);
                }
            }
        }
    }
    
    if (scr_contract_exists("catacombs_Relic", _dungeon_x, _dungeon_y))
    {
        with (o_db_relic_curse)
            instance_destroy();
    }
    
    if (global.playerGridX != _dungeon_x || global.playerGridY != _dungeon_y)
        scr_globaltile_dungeon_set("dungeon_is_open", false, _dungeon_x, _dungeon_y);
    
    scr_globaltile_dungeon_set("has_contract", false, _dungeon_x, _dungeon_y);
    scr_globaltile_dungeon_set("isComplete", false, _dungeon_x, _dungeon_y);
    scr_globaltile_dungeon_delete("ascension_has_ended", _dungeon_x, _dungeon_y);
    scr_globaltile_dungeon_delete("carouse_apply1", _dungeon_x, _dungeon_y);
    scr_globaltile_dungeon_delete("carouse_apply2", _dungeon_x, _dungeon_y);
    
    if (arg1)
    {
        if (_dungeon_tier < 4)
        {
            var _contract_complete_count = scr_globaltile_get("contract_complete_count", _dungeon_x, _dungeon_y, 0);
            scr_globaltile_set("contract_complete_count", _contract_complete_count + 1, _dungeon_x, _dungeon_y);
        }
    }
    
    scr_globaltile_dungeon_delete("dungeon_modification_show", _dungeon_x, _dungeon_y);
    
    if (arg3)
        scr_dungeon_reset_time(_dungeon_x, _dungeon_y);
    else
        scr_globaltile_dungeon_set("dungeon_reset", 0, _dungeon_x, _dungeon_y);
    
    if (!arg1 && arg4)
    {
        var _chance = 100;
        
        if (arg2 && ds_map_find_value(arg0, "Contract_Expiration") <= 0)
            _chance = _village_aftermath_chance;
        
        if (scr_chance_value(_chance))
        {
            var _modificator = scr_contract_get_info(arg0, "Dungeon_Aftermath", true);
            var _modificator_array = string_split_custom(_modificator, ", ");
            _modificator = _modificator_array[irandom(array_length(_modificator_array) - 1)];
            scr_globaltile_dungeon_set("contract_modification", _modificator, _dungeon_x, _dungeon_y);
        }
    }
}

function scr_contract_quest_items_delete(arg0, arg1, arg2)
{
    var _target_list = ds_map_find_value(arg0, "Targets");
    var _target_list_size = ds_list_size(_target_list);
    var _is_delete = false;
    
    for (var i = 0; i < _target_list_size; i++)
    {
        var _list = ds_list_find_value(_target_list, i);
        var _size = ds_list_size(ds_list_find_value(_target_list, i));
        
        for (var j = 0; j < _size; j += 6)
        {
            var _task_id = ds_list_find_value(_list, j);
            
            if (arg1)
            {
                var _target_count = ds_list_find_value(_list, j + 2);
                
                if (ds_list_find_value(_list, j + 1) < _target_count)
                    ds_list_set(_list, j + 1, _target_count);
                
                ds_list_set(_list, j + 4, 1);
            }
            
            ds_list_set(_list, j + 5, "0/0");
            
            if (!arg2)
            {
                var _item_count = ds_list_find_value(_list, j + 1);
                
                with (o_inv_slot)
                {
                    if (!ds_map_find_value(data, "is_quest_item"))
                        continue;
                    
                    if (ds_map_find_value(data, "idName") == _task_id)
                    {
                        ds_map_replace(data, "is_quest_item", false);
                        
                        if (arg1)
                        {
                            equipped = false;
                            equipped_id = -4;
                            equipped_highlight_alpha = 0;
                            _item_count--;
                            instance_destroy();
                        }
                        
                        if (_item_count <= 0)
                        {
                            _is_delete = true;
                            break;
                        }
                    }
                }
                
                if (!_is_delete)
                {
                    with (c_inv_moneybag)
                    {
                        var _loot_list = ds_map_find_value(data, "lootList");
                        var _loot_list_size = ds_list_size(_loot_list);
                        var k = _loot_list_size - 1;
                        
                        while (k >= 0)
                        {
                            var _loot = ds_list_find_value(_loot_list, k);
                            var _data = ds_list_find_value(_loot, 1);
                            
                            if (ds_map_find_value(_data, "is_quest_item"))
                            {
                                if (ds_map_find_value(_data, "idName") == _task_id)
                                {
                                    ds_map_replace(_data, "is_quest_item", false);
                                    
                                    if (arg1)
                                    {
                                        _loot = __dsDebuggerListDestroy(_loot);
                                        ds_list_delete(_loot_list, k);
                                        _item_count--;
                                    }
                                    
                                    if (_item_count <= 0)
                                    {
                                        _is_delete = true;
                                        break;
                                    }
                                }
                            }
                            
                            k--;
                        }
                    }
                }
                
                if (!_is_delete)
                {
                    with (o_weapon_loot)
                    {
                        if (!ds_map_find_value(data, "is_quest_item"))
                            continue;
                        
                        if (ds_map_find_value(data, "idName") == _task_id)
                        {
                            ds_map_replace(data, "is_quest_item", false);
                            
                            if (arg1)
                            {
                                _item_count--;
                                instance_destroy();
                            }
                            
                            if (_item_count <= 0)
                            {
                                _is_delete = true;
                                break;
                            }
                        }
                    }
                }
            }
        }
    }
}
