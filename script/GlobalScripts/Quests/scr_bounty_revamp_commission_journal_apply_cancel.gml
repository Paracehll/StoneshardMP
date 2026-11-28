function scr_bounty_revamp_commission_journal_apply_cancel()
{
    var _contract = argument[0];
    
    if (!gml_Script_scr_bounty_revamp_commission_journal_valid_contract(_contract) || !variable_global_exists("characterDataMap") || !is_numeric(global.characterDataMap) || !ds_exists(global.characterDataMap, ds_type_map))
        return false;
    
    var _round = ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_round", 0);
    var _cancelled = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_cancelled_round", 0);
    
    if (_round <= 0 || _round != _cancelled)
        return false;
    
    ds_map_set(_contract.data, "bounty_revamp_commission_state", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_kind", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_progress", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_goal", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_reward", 0);
    return true;
}
