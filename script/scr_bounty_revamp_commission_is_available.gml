function scr_bounty_revamp_commission_is_available()
{
    var _contract = argument[0];
    
    if (!instance_exists(_contract) || _contract.object_index != asset_get_index("o_inv_bounty_shop_contract") || !variable_instance_exists(_contract, "data") || !is_numeric(_contract.data) || !ds_exists(_contract.data, ds_type_map) || ds_map_find_value_ext(_contract.data, "idName", "") != "bounty_shop_contract")
        return false;
    
    if (!variable_instance_exists(_contract, "owner") || !instance_exists(_contract.owner) || _contract.owner.object_index != o_inventory || variable_instance_get_ext(_contract, "slotDestroyed", false) || instance_exists(o_trade_inventory))
        return false;
    
    return true;
}
