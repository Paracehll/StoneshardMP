function scr_contractsMapInit()
{
    if (variable_global_exists("__smh_scr_contractsMapInit"))
    {
        if (global.__smh_scr_contractsMapInit)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_contractsMapInit", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (global.is_load_game)
    {
        global.contractsDatabaseList = ds_map_find_value(ds_map_find_value(global.saveDataMap, "contractsDataMap"), "contractsDatabaseList");
        global.contractsDataList = ds_map_find_value(ds_map_find_value(global.saveDataMap, "contractsDataMap"), "contractsDataList");
    }
    else
    {
        global.contractsDatabaseList = __dsDebuggerListCreate();
        global.contractsDataList = __dsDebuggerListCreate();
        var _size = ds_map_size(global.contract_raw_data);
        var _key = ds_map_find_first(global.contract_raw_data);
        
        for (var i = 0; i < _size; i++)
        {
            var _contract_data = __dsDebuggerMapCreate();
            var _target_list = __dsDebuggerListCreate();
            ds_map_add_list(_contract_data, "Targets", _target_list);
            ds_map_add(_contract_data, "contract_id", _key);
            ds_map_add(_contract_data, "Contract_Deadline", string_to_real(ds_map_find_value(ds_map_find_value(global.contract_raw_data, _key), "Contract_Deadline")) * 24);
            ds_map_add(_contract_data, "Contract_Expiration", string_to_real(ds_map_find_value(ds_map_find_value(global.contract_raw_data, _key), "Contract_Expiration")));
            ds_map_add(_contract_data, "Contract_Progress", 0);
            ds_map_add(_contract_data, "Position", i);
            ds_map_add(_contract_data, "Village_xy", "0/0");
            ds_map_add(_contract_data, "Contract_Reward", "0");
            ds_map_add(_contract_data, "Content_Type", -4);
            ds_map_add(_contract_data, "Refresh", 0);
            ds_map_add(_contract_data, "Contract_NPC", -4);
            ds_map_add(_contract_data, "Save_NPC", -4);
            ds_map_add(_contract_data, "NPC_Reward", -4);
            ds_map_add(_contract_data, "NPC_Name", "");
            ds_map_add(_contract_data, "Boss_Type", object_get_name(o_occultist));
            ds_map_add(_contract_data, "isActive", false);
            ds_map_add(_contract_data, "isTaken", false);
            ds_map_add(_contract_data, "isComplete", false);
            ds_map_add(_contract_data, "isGenerate", false);
            ds_map_add(_contract_data, "CD", 0);
            ds_map_add(_contract_data, "DungeonID", -4);
            ds_map_add(_contract_data, "Boss_ID", -4);
            ds_map_add(_contract_data, "Dungeon_Coordinate", "0/0");
            ds_map_add(_contract_data, "Village_Name_Index", 0);
            ds_map_add(_contract_data, "Reputation_Reward", 0);
            ds_map_add(_contract_data, "Reputation_Reward_Brynn", 0);
            ds_map_add(_contract_data, "Prepaid", 0);
            ds_map_add(_contract_data, "Owner_Name", -4);
            ds_list_add(global.contractsDatabaseList, _contract_data);
            _key = ds_map_find_next(global.contract_raw_data, _key);
        }
        
        _size = ds_list_size(global.contractsDatabaseList);
        
        for (var i = 0; i < _size; i++)
            ds_list_mark_as_map(global.contractsDatabaseList, i);
        
        var _contractsDataMap = __dsDebuggerMapCreate();
        ds_map_add_list(_contractsDataMap, "contractsDatabaseList", global.contractsDatabaseList);
        ds_map_add_list(_contractsDataMap, "contractsDataList", global.contractsDataList);
        ds_map_add_map(global.saveDataMap, "contractsDataMap", _contractsDataMap);
    }
}
