function scr_contract_finish(arg0)
{
    if (variable_global_exists("__smh_scr_contract_finish"))
    {
        if (global.__smh_scr_contract_finish)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_contract_finish", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _money = ds_map_find_value(arg0, "Contract_Reward");
    var _reward_mod = ds_map_find_value_ext(arg0, "Contract_Reward_Modifier", 0);
    var _prepaid_amount = ds_map_find_value(arg0, "Prepaid");
    var _contract_index = scr_contract_get_index(arg0);
    var _reputation = ds_map_find_value_ext(arg0, "Reputation_Reward", 0);
    
    if (scr_caravanUpgradeIsOpen("Rep"))
    {
        var _villagesArray = scr_glmap_getLocationByClass("Village");
        var _villagesArrayLength = array_length(_villagesArray);
        
        for (var i = 0; i < _villagesArrayLength; i++)
        {
            var _villageDataStruct = _villagesArray[i];
            var _villageX = _villageDataStruct.x;
            var _villageY = _villageDataStruct.y;
            
            if (scr_globaltile_reputation_get_tier(_villageX, _villageY) == "respect")
            {
                _reward_mod += 10;
                _reputation += 10;
            }
        }
    }
    
    if (scr_contract_get(_contract_index, "contract_id") == "catacombs_Posters")
    {
        var _item_count = scr_contract_get_target(arg0, "contract_poster", 1) - 2;
        
        if (_item_count > 0)
        {
            _reward_mod += (25 * _item_count);
            _reputation += (10 * _item_count);
        }
    }
    
    if (scr_contract_check_trophy(arg0))
    {
        _reward_mod += 10;
        _reputation += 10;
    }
    
    ds_map_replace(arg0, "Reputation_Reward", _reputation);
    
    if (_prepaid_amount > 0)
        _money = max(1, _money - _prepaid_amount);
    
    _money *= ((100 + _reward_mod) / 100);
    scr_contract_delete_trophy(arg0);
    scr_contract_delete(arg0, true);
    scr_reward_ext(math_round(_money));
    var _location = scr_globaltile_get("Owner");
    
    if (_location == "Osbrook")
    {
        if (scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_Contracts") == 0)
        {
            scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_Contracts", 1);
            scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_RemindOdar", 0);
        }
    }
}
