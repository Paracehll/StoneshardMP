function scr_bounty_revamp_commission_abandon()
{
    var _contract = argument[0];
    var _available = asset_get_index("scr_bounty_revamp_commission_is_available");
    var _query = asset_get_index("scr_bounty_revamp_commission_query");
    
    if (_available == -1 || _query == -1 || !script_execute(_available, _contract) || script_execute(_query, _contract) != 1)
        return false;
    
    ds_map_set(_contract.data, "bounty_revamp_commission_state", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_kind", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_progress", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_goal", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_reward", 0);
    var _journal_sync = asset_get_index("scr_bounty_revamp_commission_journal_sync");
    
    if (_journal_sync != -1)
        script_execute(_journal_sync, _contract);
    
    var _refresh = asset_get_index("scr_bounty_shop_item_ensure");
    
    if (_refresh != -1)
        script_execute(_refresh, _contract);
    
    scr_actionsLogAddMessage((global.language == 3) ? "~y~赏金委托已放弃：~/~本批候选仍可接取" : "~y~Bounty commission abandoned:~/~ the same offers remain available");
    return true;
}
