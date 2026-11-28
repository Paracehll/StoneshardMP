function scr_bounty_pouch_should_show_upgrade()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    var _ensure = asset_get_index("scr_bounty_pouch_item_ensure");
    
    if (_get_item == -1 || _ensure == -1)
        return false;
    
    var _item = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_item) || !script_execute(_ensure, _item))
        return false;
    
    if (ds_map_find_value_ext(_item.data, "idName", "") != "BountyMoneybag")
        return false;
    
    if (!variable_instance_exists(_item, "slotDestroyed") || _item.slotDestroyed)
        return false;
    
    return ds_map_find_value_ext(_item.data, "bp_level", 1) < 4;
}
