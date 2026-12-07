function scr_bounty_revamp_commission_ensure()
{
    var _contract = argument[0];
    
    if (!instance_exists(_contract) || !variable_instance_exists(_contract, "data") || !is_numeric(_contract.data) || !ds_exists(_contract.data, ds_type_map) || ds_map_find_value_ext(_contract.data, "idName", "") != "bounty_shop_contract")
        return false;
    
    var _generate = asset_get_index("scr_bounty_revamp_commission_generate");
    
    if (_generate == -1)
        return false;
    
    if (ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_schema", 0) < 1)
        return script_execute(_generate, _contract);
    
    if (ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_state", 0) == 3 && ds_map_find_value_ext(_contract.data, "bounty_shop_restock_timestamp", 0) > ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_batch_timestamp", 0))
        return script_execute(_generate, _contract);
    
    return true;
}
