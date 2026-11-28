function scr_bounty_revamp_blueprint_ensure()
{
    var _contract = argument[0];
    
    if (!instance_exists(_contract) || !variable_instance_exists(_contract, "data") || !is_numeric(_contract.data) || !ds_exists(_contract.data, ds_type_map) || ds_map_find_value_ext(_contract.data, "idName", "") != "bounty_shop_contract")
        return false;
    
    if (!ds_map_exists(_contract.data, "bounty_revamp_blueprint_kills"))
        ds_map_set(_contract.data, "bounty_revamp_blueprint_kills", 0);
    
    if (!ds_map_exists(_contract.data, "bounty_revamp_blueprint_delivered"))
        ds_map_set(_contract.data, "bounty_revamp_blueprint_delivered", false);
    
    if (!ds_map_exists(_contract.data, "bounty_revamp_blueprint_full_notified"))
        ds_map_set(_contract.data, "bounty_revamp_blueprint_full_notified", false);
    
    var _opened = scr_atr("recipesConsumsOpened");
    
    if (!__is_undefined(_opened) && ds_exists(_opened, ds_type_list) && ds_list_find_index(_opened, "bounty_basket_recipe") != -1)
        ds_map_set(_contract.data, "bounty_revamp_blueprint_delivered", true);
    
    return true;
}
