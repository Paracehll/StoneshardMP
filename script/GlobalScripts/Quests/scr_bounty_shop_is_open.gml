function scr_bounty_shop_is_open()
{
    var _trade = instance_find(o_trade_inventory, 0);
    
    if (!instance_exists(_trade) || variable_instance_get_ext(_trade, "bounty_shop_closing", false))
        return false;
    
    var _contract = _trade.owner;
    return instance_exists(_contract) && variable_instance_exists(_contract, "data") && is_numeric(_contract.data) && ds_exists(_contract.data, ds_type_map) && ds_map_find_value_ext(_contract.data, "idName", "") == "bounty_shop_contract";
}
