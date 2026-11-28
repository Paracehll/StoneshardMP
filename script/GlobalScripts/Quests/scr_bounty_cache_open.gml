function scr_bounty_cache_open()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    var _ensure = asset_get_index("scr_bounty_cache_item_ensure");
    var _find_consum = asset_get_index("scr_bounty_cache_find_consum");
    var _find_unique = asset_get_index("scr_bounty_cache_find_unique_equipment");
    
    if (_get_item == -1 || _ensure == -1 || _find_consum == -1 || _find_unique == -1)
        return false;
    
    var _cache = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_cache) || !script_execute(_ensure, _cache))
        return false;
    
    if (!instance_exists(_cache.owner) || _cache.owner.object_index == o_trade_inventory)
        return false;
    
    var _level = ds_map_find_value_ext(_cache.data, "bounty_cache_level", 1);
    var _reward_kind = "";
    var _reward_id = "";
    var _reward_quality = 1;
    
    if (_level >= 3 && _level <= 5 && random(1) < gml_Script_scr_bounty_get_chance(0.12))
    {
        _reward_id = script_execute(_find_unique, _level);
        
        if (_reward_id != "")
        {
            _reward_kind = "equipment";
            _reward_quality = 6;
        }
    }
    
    if (_reward_kind == "" && _level <= 5 && random(1) < gml_Script_scr_bounty_get_chance(0.65))
    {
        __dsDebuggerListClear(global.item_buffer);
        _reward_id = scr_find_weapon_params(_level, _level, "all", "all", "aldor common uncommon rare brynn aldwynn maen elven nistra fjall skadia magic", false, "all", true);
        
        if (!__is_undefined(_reward_id) && _reward_id != -4 && _reward_id != "")
            _reward_kind = "equipment";
    }
    
    if (_reward_kind == "")
    {
        _reward_id = script_execute(_find_consum, _level);
        
        if (_reward_id != "")
            _reward_kind = "consumable";
    }
    
    if (_reward_kind == "" && _level <= 5)
    {
        __dsDebuggerListClear(global.item_buffer);
        _reward_id = scr_find_weapon_params(_level, _level, "all", "all", "aldor common uncommon rare brynn aldwynn maen elven nistra fjall skadia magic", false, "all", true);
        
        if (!__is_undefined(_reward_id) && _reward_id != -4 && _reward_id != "")
            _reward_kind = "equipment";
    }
    
    if (_reward_kind == "")
    {
        if (global.language == 3)
            scr_actionsLogAddMessage("~r~随机宝箱未找到有效奖励，宝箱未消耗~/~");
        else
            scr_actionsLogAddMessage("~r~No valid cache reward was found; the cache was not consumed~/~");
        
        return false;
    }
    
    with (_cache)
        scr_item_select(false);
    
    scr_item_destroy(_cache, false);
    var _reward = -4;
    
    if (_reward_kind == "equipment")
    {
        with (o_inventory)
            _reward = scr_inventory_add_weapon(_reward_id, _reward_quality, true, true, true, true);
    }
    else
    {
        var _reward_object = asset_get_index("o_inv_" + _reward_id);
        var _record_artifact = _level == 6 && ds_list_find_index(scr_atr("specialItemsPool"), _reward_id) == -1;
        
        with (o_inventory)
            _reward = scr_inventory_add_item(_reward_object, id, -4, true, -4, true, _record_artifact);
    }
    
    var _dropped = !instance_exists(_reward);
    
    if (global.language == 3)
    {
        if (_dropped)
            scr_actionsLogAddMessage("~y~随机宝箱：~/~ 奖励已生成，背包空间不足时会掉落在角色附近");
        else
            scr_actionsLogAddMessage("~y~随机宝箱：~/~ 奖励已放入背包");
    }
    else if (_dropped)
    {
        scr_actionsLogAddMessage("~y~Random Cache:~/~ reward generated and dropped nearby if inventory space was insufficient");
    }
    else
    {
        scr_actionsLogAddMessage("~y~Random Cache:~/~ reward added to the inventory");
    }
    
    scr_allturn();
    return true;
}
