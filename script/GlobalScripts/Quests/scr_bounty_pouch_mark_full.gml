function scr_bounty_pouch_mark_full()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    var _ensure = asset_get_index("scr_bounty_pouch_item_ensure");
    var _amount_fn = asset_get_index("scr_bounty_pouch_get_content_amount");
    var _currency_fn = asset_get_index("scr_bounty_pouch_has_only_required_currency");
    
    if (_get_item == -1 || _ensure == -1 || _amount_fn == -1 || _currency_fn == -1)
        return false;
    
    var _item = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_item) || !script_execute(_ensure, _item))
        return false;
    
    if (argument_count < 2 || !argument[1])
        return false;
    
    var _level = ds_map_find_value_ext(_item.data, "bp_level", 1);
    
    if (_level >= 4 || ds_map_find_value_ext(_item.data, "bp_upgrade_ready", false))
        return false;
    
    if (!script_execute(_currency_fn, _item))
        return false;
    
    var _full_amount = script_execute(_amount_fn, _item);
    
    if (_full_amount <= 0)
        return false;
    
    ds_map_replace(_item.data, "bp_upgrade_ready", true);
    ds_map_replace(_item.data, "bp_full_amount", _full_amount);
    script_execute(_ensure, _item);
    
    if (global.language == 3)
        scr_actionsLogAddMessage("~y~" + _item.name + "~/~ 已装满，可右键升级");
    else
        scr_actionsLogAddMessage("~y~" + _item.name + "~/~ is full and can now be upgraded");
    
    return true;
}
