function scr_bounty_shop_open()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    var _ensure = asset_get_index("scr_bounty_shop_item_ensure");
    var _generate = asset_get_index("scr_bounty_shop_generate_stock");
    
    if (_get_item == -1 || _ensure == -1 || _generate == -1)
        return false;
    
    var _contract = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_contract) || !script_execute(_ensure, _contract))
        return false;
    
    if (instance_exists(o_trade_inventory) || instance_exists(o_ingame_menu_button) || instance_exists(o_stash_inventory) || instance_exists(o_craftingMenu))
        return false;
    
    if (instance_exists(o_player) && o_player.in_battle > 0)
    {
        if (global.language == 3)
            scr_actionsLogAddMessage("~r~战斗中无法打开赏金商店~/~");
        else
            scr_actionsLogAddMessage("~r~The bounty shop cannot be opened during combat~/~");
        
        return false;
    }
    
    var _restock_timestamp = ds_map_find_value_ext(_contract.data, "bounty_shop_restock_timestamp", scr_timeGetTimestamp());
    var _restock_hours = variable_instance_get_ext(_contract, "Restock_Time", 72);
    
    if (scr_timeGetPassed(_restock_timestamp, 2) >= _restock_hours && ds_map_find_value_ext(_contract.data, "bounty_shop_stock_ready", false))
    {
        ds_map_change_list(_contract.data, "bounty_shop_stock", __dsDebuggerListCreate());
        ds_map_set(_contract.data, "bounty_shop_stock_ready", false);
        ds_map_set(_contract.data, "bounty_shop_gold", 12000);
        _contract.gold = 12000;
    }
    
    with (_contract)
        scr_item_select(false);
    
    var _trade = scr_guiCreateContainer(global.guiBaseContainerSideLeft, asset_get_index("o_trade_inventory"));
    
    if (!instance_exists(_trade))
        return false;
    
    with (_trade)
    {
        owner = _contract;
        event_user(0);
    }
    
    var _stock = ds_map_find_value(_contract.data, "bounty_shop_stock");
    
    if (ds_map_find_value_ext(_contract.data, "bounty_shop_stock_ready", false))
        scr_loadContainerContent(_stock, asset_get_index("o_trade_inventory"), -4, _trade, true, false);
    else
        script_execute(_generate, _contract, _trade);
    
    var _shop_gold = ds_map_find_value_ext(_contract.data, "bounty_shop_gold", 12000);
    
    with (_trade)
    {
        var _moneybag = scr_inventory_add_item(asset_get_index("o_inv_moneybag_trade"));
        
        if (instance_exists(_moneybag))
        {
            with (_moneybag)
                scr_container_add_gold(_shop_gold);
        }
        
        event_user(1);
        event_user(5);
    }
    
    _contract.is_dialog = true;
    scr_gold_count();
    return true;
}
