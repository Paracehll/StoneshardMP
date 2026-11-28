function scr_playerPerkDelete(arg0)
{
    if (is_string(arg0))
        arg0 = __asset_get_index(arg0);
    
    assert(is_numeric(arg0) && object_exists(arg0) && object_is_ancestor(arg0, o_perks));
    var _perk_key = object_get_name(arg0);
    var _perk_list = ds_map_find_value(global.characterDataMap, "perksList");
    var _list_index = ds_list_find_index(_perk_list, _perk_key);
    
    if (_list_index != -1)
        ds_list_delete(_perk_list, arg0);
    
    with (arg0)
        instance_destroy();
    
    scr_perkTriggerPresenceUpdate();
}
