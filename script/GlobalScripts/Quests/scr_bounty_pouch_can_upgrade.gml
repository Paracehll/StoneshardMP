function scr_bounty_pouch_can_upgrade()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    var _show = asset_get_index("scr_bounty_pouch_should_show_upgrade");
    var _ensure = asset_get_index("scr_bounty_pouch_item_ensure");
    
    if (_get_item == -1 || _show == -1 || _ensure == -1)
        return false;
    
    var _item = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_item) || !script_execute(_show, _item) || !script_execute(_ensure, _item))
        return false;
    
    if (!variable_instance_exists(_item, "owner") || !instance_exists(_item.owner))
        return false;
    
    if (_item.owner.object_index == o_trade_inventory)
        return false;
    
    if (!ds_map_find_value_ext(_item.data, "bp_upgrade_ready", false))
        return false;
    
    var _amount_fn = asset_get_index("scr_bounty_pouch_get_content_amount");
    var _currency_fn = asset_get_index("scr_bounty_pouch_has_only_required_currency");
    var _confirmed_amount = ds_map_find_value_ext(_item.data, "bp_full_amount", 0);
    var _current_amount = (_amount_fn == -1) ? 0 : script_execute(_amount_fn, _item);
    var _currency_valid = _currency_fn != -1 && script_execute(_currency_fn, _item);
    
    if (!_currency_valid || _confirmed_amount <= 0 || _current_amount < _confirmed_amount)
    {
        ds_map_replace(_item.data, "bp_upgrade_ready", false);
        ds_map_replace(_item.data, "bp_full_amount", 0);
        script_execute(_ensure, _item);
        return false;
    }
    
    return true;
}
