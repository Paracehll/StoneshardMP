function scr_bounty_revamp_commission_on_kill()
{
    var _contract = argument[0];
    var _enemy = argument[1];
    var _tier = argument[2];
    var _is_boss = argument[3];
    var _available = asset_get_index("scr_bounty_revamp_commission_is_available");
    var _query = asset_get_index("scr_bounty_revamp_commission_query");
    
    if (_available == -1 || _query == -1 || !instance_exists(_enemy) || !script_execute(_available, _contract) || script_execute(_query, _contract) != 1)
        return false;
    
    var _kind = ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_kind", 0);
    var _matches = false;
    
    if (_kind == 1)
        _matches = variable_instance_get_ext(_enemy, "faction_key", "") == ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_faction", "Brigand");
    else if (_kind == 2)
        _matches = _tier >= ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_min_tier", 1);
    else if (_kind == 3)
        _matches = _is_boss;
    
    if (!_matches)
        return false;
    
    var _goal = ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_goal", 1);
    var _progress = min(_goal, ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_progress", 0) + 1);
    ds_map_set(_contract.data, "bounty_revamp_commission_progress", _progress);
    
    if (_progress >= _goal)
    {
        ds_map_set(_contract.data, "bounty_revamp_commission_state", 2);
        scr_actionsLogAddMessage((global.language == 3) ? "~y~赏金委托完成：~/~契约上的奖励已可领取" : "~y~Bounty commission completed:~/~ the contract reward is ready to claim");
    }
    
    var _journal_sync = asset_get_index("scr_bounty_revamp_commission_journal_sync");
    
    if (_journal_sync != -1)
        script_execute(_journal_sync, _contract);
    
    var _refresh = asset_get_index("scr_bounty_shop_item_ensure");
    
    if (_refresh != -1)
        script_execute(_refresh, _contract);
    
    return true;
}
