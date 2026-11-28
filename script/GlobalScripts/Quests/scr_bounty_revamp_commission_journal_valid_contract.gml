function scr_bounty_revamp_commission_journal_valid_contract()
{
    var _contract = argument[0];
    return instance_exists(_contract) && _contract.object_index == asset_get_index("o_inv_bounty_shop_contract") && variable_instance_exists(_contract, "data") && is_numeric(_contract.data) && ds_exists(_contract.data, ds_type_map) && ds_map_find_value_ext(_contract.data, "idName", "") == "bounty_shop_contract";
}
