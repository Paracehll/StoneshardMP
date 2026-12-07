function scr_bounty_revamp_commission_accept()
{
    var _contract = argument[0];
    var _kind = argument[1];
    var _available = asset_get_index("scr_bounty_revamp_commission_is_available");
    var _query = asset_get_index("scr_bounty_revamp_commission_query");
    var _reward_fn = asset_get_index("scr_bounty_revamp_commission_base_reward");
    
    if (_available == -1 || _query == -1 || _reward_fn == -1 || !script_execute(_available, _contract) || script_execute(_query, _contract) != 0 || _kind < 1 || _kind > 3 || _kind != round(_kind))
        return false;
    
    var _goals = [8, 10, 1];
    ds_map_set(_contract.data, "bounty_revamp_commission_kind", _kind);
    ds_map_set(_contract.data, "bounty_revamp_commission_goal", _goals[_kind - 1]);
    ds_map_set(_contract.data, "bounty_revamp_commission_reward", script_execute(_reward_fn, _contract, _kind));
    ds_map_set(_contract.data, "bounty_revamp_commission_progress", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_state", 1);
    var _journal_begin = asset_get_index("scr_bounty_revamp_commission_journal_begin");
    
    if (_journal_begin != -1)
        script_execute(_journal_begin, _contract);
    
    var _refresh = asset_get_index("scr_bounty_shop_item_ensure");
    
    if (_refresh != -1)
        script_execute(_refresh, _contract);
    
    var _title_fn = asset_get_index("scr_bounty_revamp_commission_title");
    
    if (_title_fn != -1)
    {
        var _title = script_execute(_title_fn, _contract, _kind);
        scr_actionsLogAddMessage((global.language == 3) ? ("~y~赏金委托已接取：~/~" + _title + "（" + string(_goals[_kind - 1]) + "）") : ("~y~Bounty commission accepted:~/~ " + _title + " (" + string(_goals[_kind - 1]) + ")"));
    }
    
    return true;
}
