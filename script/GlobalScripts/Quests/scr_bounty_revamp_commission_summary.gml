function scr_bounty_revamp_commission_summary()
{
    var _contract = argument[0];
    var _query = asset_get_index("scr_bounty_revamp_commission_query");
    var _title_fn = asset_get_index("scr_bounty_revamp_commission_title");
    
    if (_query == -1 || _title_fn == -1)
        return "";
    
    var _state = script_execute(_query, _contract);
    
    if (_state < 0)
        return "";
    
    var _chinese = global.language == 3;
    var _prefix = _chinese ? "~y~商会委托~/~：" : "~y~Guild Commission~/~: ";
    
    if (_state == 0)
        return _prefix + (_chinese ? "可接取（3选1）" : "Available (choose one of three)");
    
    if (_state == 3)
        return _prefix + (_chinese ? "等待商店下次补货" : "Awaiting the next shop restock");
    
    var _title = script_execute(_title_fn, _contract, ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_kind", 0));
    var _progress = ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_progress", 0);
    var _goal = ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_goal", 0);
    var _text = _prefix + _title + " " + string(_progress) + "/" + string(_goal);
    
    if (_state == 2)
        _text += (_chinese ? "（奖励待领取）" : " (reward ready)");
    
    return _text;
}
