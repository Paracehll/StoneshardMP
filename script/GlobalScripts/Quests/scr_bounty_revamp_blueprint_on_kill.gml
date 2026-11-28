function scr_bounty_revamp_blueprint_on_kill()
{
    var _contract = argument[0];
    var _ensure = asset_get_index("scr_bounty_revamp_blueprint_ensure");
    
    if (_ensure == -1 || !script_execute(_ensure, _contract) || _contract.object_index != asset_get_index("o_inv_bounty_shop_contract") || !variable_instance_exists(_contract, "owner") || !instance_exists(_contract.owner) || _contract.owner.object_index != o_inventory || variable_instance_get_ext(_contract, "slotDestroyed", false) || ds_map_find_value_ext(_contract.data, "bounty_revamp_blueprint_delivered", false))
        return false;
    
    var _has_object = asset_get_index("scr_bounty_pouch_player_has_object");
    
    if (_has_object == -1 || script_execute(_has_object, "o_inv_recipe_bounty_basket_recipe"))
        return false;
    
    var _pouch_obj = asset_get_index("o_inv_bounty_moneybag");
    var _pouch_ensure = asset_get_index("scr_bounty_pouch_item_ensure");
    
    if (_pouch_obj == -1 || _pouch_ensure == -1)
        return false;
    
    var _pouches = [];
    
    with (o_inv_slot)
    {
        if (object_index == _pouch_obj && instance_exists(owner) && owner.object_index == o_inventory && !slotDestroyed && script_execute(_pouch_ensure, id) && ds_map_find_value_ext(data, "bp_level", 1) == 4)
            array_push(_pouches, id);
    }
    
    if (array_length(_pouches) == 0)
        return false;
    
    var _kills = min(300, ds_map_find_value_ext(_contract.data, "bounty_revamp_blueprint_kills", 0) + 1);
    ds_map_set(_contract.data, "bounty_revamp_blueprint_kills", _kills);
    
    if (_kills < 300)
        return true;
    
    var _recipe_obj = asset_get_index("o_inv_recipe_bounty_basket_recipe");
    var _mark = asset_get_index("scr_bounty_revamp_blueprint_mark_delivered");
    
    if (_recipe_obj == -1 || _mark == -1)
        return true;
    
    for (var _i = 0; _i < array_length(_pouches); _i++)
    {
        var _added = false;
        
        with (_pouches[_i])
            _added = scr_container_add_new_item(_recipe_obj, 1);
        
        if (_added)
        {
            script_execute(_mark, _contract);
            scr_actionsLogAddMessage((global.language == 3) ? "~y~商会图纸保障：~/~随机寻宝背包图纸已放入四级钱袋" : "~y~Guild schematic guarantee:~/~ the Treasure Backpack Schematic was added to a level 4 pouch");
            return true;
        }
    }
    
    if (!ds_map_find_value_ext(_contract.data, "bounty_revamp_blueprint_full_notified", false))
    {
        ds_map_set(_contract.data, "bounty_revamp_blueprint_full_notified", true);
        scr_actionsLogAddMessage((global.language == 3) ? "~y~商会图纸保障已达成：~/~四级钱袋装满，图纸保留待交付" : "~y~Guild schematic guarantee reached:~/~ level 4 pouches are full; delivery remains pending");
    }
    
    return true;
}
