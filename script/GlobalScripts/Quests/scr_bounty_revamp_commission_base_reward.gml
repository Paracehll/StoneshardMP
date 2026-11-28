function scr_bounty_revamp_commission_base_reward()
{
    var _contract = argument[0];
    var _kind = argument[1];
    
    if (!instance_exists(_contract) || !variable_instance_exists(_contract, "data") || !is_numeric(_contract.data) || !ds_exists(_contract.data, ds_type_map))
        return 0;
    
    if (_kind == 1)
        return 50;
    
    if (_kind == 2)
        return 75;
    
    if (_kind == 3)
        return 100;
    
    return 0;
}
