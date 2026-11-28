function scr_bounty_revamp_blueprint_summary()
{
    var _contract = argument[0];
    var _ensure = asset_get_index("scr_bounty_revamp_blueprint_ensure");
    
    if (_ensure == -1 || !script_execute(_ensure, _contract))
        return "";
    
    var _chinese = global.language == 3;
    var _prefix = _chinese ? "~y~图纸保障~/~：" : "~y~Schematic Guarantee~/~: ";
    var _opened = scr_atr("recipesConsumsOpened");
    
    if (!__is_undefined(_opened) && ds_exists(_opened, ds_type_list) && ds_list_find_index(_opened, "bounty_basket_recipe") != -1)
        return _prefix + (_chinese ? "已学会" : "Learned");
    
    if (ds_map_find_value_ext(_contract.data, "bounty_revamp_blueprint_delivered", false))
        return _prefix + (_chinese ? "已交付" : "Delivered");
    
    var _has_object = asset_get_index("scr_bounty_pouch_player_has_object");
    
    if (_has_object != -1 && script_execute(_has_object, "o_inv_recipe_bounty_basket_recipe"))
        return _prefix + (_chinese ? "图纸已持有" : "Schematic owned");
    
    var _kills = clamp(ds_map_find_value_ext(_contract.data, "bounty_revamp_blueprint_kills", 0), 0, 300);
    
    if (_kills >= 300)
        return _prefix + (_chinese ? "待交付（钱袋空间不足）" : "Delivery pending (pouches full)");
    
    return _prefix + string(_kills) + "/300";
}
