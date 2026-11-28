function scr_contract_add(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_contract_add"))
    {
        if (global.__smh_scr_contract_add)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_contract_add", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    ds_map_replace(arg0, "isGenerate", true);
    arg0 = ds_map_clone(arg0);
    ds_list_add(contract_list, arg0);
    ds_list_mark_as_map(contract_list, ds_list_size(contract_list) - 1);
    ds_map_replace(arg0, "Dungeon_Coordinate", string(arg1) + "/" + string(arg2));
    var _owner_village = scr_glmap_getOwnerLocation(arg1, arg2);
    var _owner_x = _owner_village.x;
    var _owner_y = _owner_village.y;
    var _coordinate = string(_owner_x) + "_" + string(_owner_y);
    var _contract_count = scr_globaltile_get("Contract_Current_Count", _owner_x, _owner_y, 0);
    scr_globaltile_set("Contract_Current_Count", _contract_count + 1, _owner_x, _owner_y);
    var _locationName = ds_map_find_value(global.locationMap, _coordinate).name;
    ds_map_replace(arg0, "Village_xy", _coordinate);
    ds_map_replace(arg0, "Contract_Village", _locationName);
    scr_contract_set_target(arg0, "Reward", scr_contract_get_village_coords(_locationName), 5);
    var _scr = scr_contract_get_info(arg0, "Script", true);
    
    if (__is_undefined(_scr))
        show_message_async(ds_map_find_value(arg0, "Name"));
    
    scr_globaltile_dungeon_set("contract_script", _scr, arg1, arg2);
    var _dungeon_danger = scr_globaltile_dungeon_get("dungeon_tier", arg1, arg2);
    ds_map_replace(arg0, "Dungeon_Danger", _dungeon_danger);
    var _modifier = scr_globaltile_dungeon_get("dungeon_modification", arg1, arg2, "N/A");
    
    if (_modifier != "N/A")
    {
        ds_map_replace(arg0, "Contract_Reward_Modifier", 25);
        ds_map_replace(arg0, "Reputation_Reward", 25);
    }
    
    var _reward = string_to_real(scr_contract_get_info(arg0, "Contract_Reward", true));
    ds_map_replace(arg0, "Contract_Reward", math_round(_reward * power(0.75 + (0.25 * _dungeon_danger), 1.636)));
    ds_map_replace(arg0, "Special_Flags", UnknownEnum.Value_0);
    var npc_obj = script_execute(__asset_get_index(_scr), "init", arg0, _dungeon_danger);
    scr_globaltile_dungeon_delete("NPC_Type", arg1, arg2);
    
    if (!__is_undefined(npc_obj))
    {
        var npc = __asset_get_index(npc_obj);
        
        if (npc >= 0)
        {
            if (object_is_ancestor(npc, o_NPC))
            {
                var _is_npc_exist = instance_exists(npc);
                var _npc_id = _is_npc_exist ? npc.id : instance_create_depth(x, y, 0, npc);
                var _npc_name_list = "saved";
                var npc_name;
                
                with (_npc_id)
                {
                    if (!_is_npc_exist)
                    {
                        if (name != "")
                            _npc_name_list = "constant";
                    }
                    else
                    {
                        var _index = ds_list_find_index(global.npc_names, name);
                        
                        if (_index < 0)
                            _npc_name_list = "constant";
                    }
                    
                    event_perform(ev_alarm, 1);
                    npc_name = name_index;
                    scr_npc_set_global_info("is_quest", 1);
                    instance_destroy_enemy_not_execute();
                }
                
                ds_map_replace(arg0, "NPC_Name", npc_name);
                ds_map_replace(arg0, "NPC_Name_List", _npc_name_list);
                scr_globaltile_dungeon_set("NPC_Type", npc_obj, arg1, arg2);
            }
        }
    }
    
    var _dungeonID = scr_globaltile_dungeon_get("id", arg1, arg2);
    ds_map_replace(arg0, "isActive", true);
    ds_map_replace(arg0, "DungeonID", _dungeonID);
    scr_contract_set_target(arg0, "Dungeon", _dungeonID);
    
    if (ds_map_find_value(arg0, "Boss_Type") != "")
    {
        var _dungeon = scr_globaltile_get("dungeon", arg1, arg2);
        var _boss_type = ds_map_find_value(arg0, "Boss_Type");
        scr_dungeon_boss_init(_dungeon, _boss_type, arg1, arg2);
    }
    
    scr_globaltile_dungeon_set("has_contract", true, arg1, arg2);
    scr_globaltile_dungeon_set("contract_map", scr_contract_get_index(arg0), arg1, arg2);
    return arg0;
}

enum UnknownEnum
{
    Value_0
}
