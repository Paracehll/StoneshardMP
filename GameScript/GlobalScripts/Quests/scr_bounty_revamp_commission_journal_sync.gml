function scr_bounty_revamp_commission_journal_sync()
{
    if (!variable_global_exists("characterDataMap") || !is_numeric(global.characterDataMap) || !ds_exists(global.characterDataMap, ds_type_map) || !instance_exists(o_player) || !instance_exists(o_inventory))
        return false;
    
    var _contract = (argument_count > 0) ? argument[0] : -4;
    var _carried = gml_Script_scr_bounty_revamp_carried_contract();
    
    if (!gml_Script_scr_bounty_revamp_commission_journal_valid_contract(_contract) || _contract != _carried)
        _contract = _carried;
    
    var _old_state = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_state", 0);
    
    if (!gml_Script_scr_bounty_revamp_commission_journal_valid_contract(_contract))
    {
        if (_old_state == 1 || _old_state == 2)
        {
            ds_map_set(global.characterDataMap, "bounty_revamp_journal_paused", true);
            return gml_Script_scr_bounty_revamp_commission_journal_render();
        }
        
        if (_old_state == 3)
            return gml_Script_scr_bounty_revamp_commission_journal_render();
        
        return false;
    }
    
    gml_Script_scr_bounty_revamp_commission_journal_apply_cancel(_contract);
    var _state = ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_state", 0);
    var _round = ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_round", 0);
    
    if (_state == 1 || _state == 2)
    {
        if (_round <= 0)
            return gml_Script_scr_bounty_revamp_commission_journal_begin(_contract);
        
        var _keys = ["kind", "progress", "goal", "faction", "min_tier"];
        var _defaults = [0, 0, 1, "Brigand", 1];
        
        for (var _i = 0; _i < array_length(_keys); _i++)
            ds_map_set(global.characterDataMap, "bounty_revamp_journal_" + _keys[_i], ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_" + _keys[_i], _defaults[_i]));
        
        var _difficulty = asset_get_index("scr_bounty_get_difficulty_multiplier");
        var _multiplier = (_difficulty == -1) ? 1 : script_execute(_difficulty);
        ds_map_set(global.characterDataMap, "bounty_revamp_journal_reward", ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_reward", 0) * _multiplier);
        ds_map_set(global.characterDataMap, "bounty_revamp_journal_round", _round);
        ds_map_set(global.characterDataMap, "bounty_revamp_journal_state", _state);
        ds_map_set(global.characterDataMap, "bounty_revamp_journal_paused", false);
        return gml_Script_scr_bounty_revamp_commission_journal_render();
    }
    
    if (_state == 3 && _round > 0 && _round == ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_round", 0) && (_old_state == 1 || _old_state == 2 || _old_state == 3))
    {
        ds_map_set(global.characterDataMap, "bounty_revamp_journal_state", 3);
        ds_map_set(global.characterDataMap, "bounty_revamp_journal_paused", false);
        return gml_Script_scr_bounty_revamp_commission_journal_render();
    }
    
    if (_state == 0 && (_old_state == 1 || _old_state == 2))
    {
        ds_map_set(global.characterDataMap, "bounty_revamp_journal_cancelled_round", _round);
        ds_map_set(global.characterDataMap, "bounty_revamp_journal_state", 4);
        ds_map_set(global.characterDataMap, "bounty_revamp_journal_paused", false);
        gml_Script_scr_bounty_revamp_commission_journal_reset();
        var _journal_refresh = asset_get_index("scr_bounty_revamp_commission_journal_refresh");
        
        if (_journal_refresh != -1)
            script_execute(_journal_refresh);
    }
    else if (_old_state == 3)
    {
        return gml_Script_scr_bounty_revamp_commission_journal_render();
    }
    
    return true;
}
