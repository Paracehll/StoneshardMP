function scr_bounty_revamp_commission_claim()
{
    var _contract = argument[0];
    var _available = asset_get_index("scr_bounty_revamp_commission_is_available");
    var _query = asset_get_index("scr_bounty_revamp_commission_query");
    
    if (_available == -1 || _query == -1 || !script_execute(_available, _contract) || script_execute(_query, _contract) != 2)
        return false;
    
    var _difficulty = asset_get_index("scr_bounty_get_difficulty_multiplier");
    var _multiplier = (_difficulty == -1) ? 1 : script_execute(_difficulty);
    var _reward = ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_reward", 0) * _multiplier;
    var _before = clamp(ds_map_find_value_ext(_contract.data, "bounty_shop_points", 0), 0, 10000);
    var _after = min(10000, _before + _reward);
    ds_map_set(_contract.data, "bounty_revamp_commission_state", 3);
    ds_map_set(_contract.data, "bounty_revamp_commission_batch_timestamp", ds_map_find_value_ext(_contract.data, "bounty_shop_restock_timestamp", 0));
    ds_map_set(_contract.data, "bounty_shop_points", _after);
    ds_map_set(_contract.data, "bounty_revamp_commission_reward", 0);
    var _journal_sync = asset_get_index("scr_bounty_revamp_commission_journal_sync");
    
    if (_journal_sync != -1)
        script_execute(_journal_sync, _contract);
    
    var _rank_up = asset_get_index("scr_bounty_revamp_rank_up");
    
    if (_rank_up != -1)
        script_execute(_rank_up, _contract, _before, _after);
    
    var _ensure = asset_get_index("scr_bounty_shop_item_ensure");
    
    if (_ensure != -1)
        script_execute(_ensure, _contract);
    
    scr_actionsLogAddMessage((global.language == 3) ? ("~y~赏金委托奖励：~/~赏金点数 +" + string(_after - _before)) : ("~y~Bounty commission reward:~/~ Bounty Points +" + string(_after - _before)));
    return true;
}
