function scr_bounty_pouch_get_upgrade_requirement_text()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    var _ensure = asset_get_index("scr_bounty_pouch_item_ensure");
    
    if (_get_item == -1 || _ensure == -1)
        return "";
    
    var _item = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_item) || !script_execute(_ensure, _item))
        return "";
    
    var _progress = asset_get_index("scr_bounty_revamp_upgrade_progress");
    return (_progress == -1) ? "" : script_execute(_progress, _item);
}
