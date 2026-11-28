function scr_bounty_revamp_commission_add_menu()
{
    var _contract = argument[0];
    var _names = argument[1];
    var _descriptions = argument[2];
    var _available = asset_get_index("scr_bounty_revamp_commission_is_available");
    var _query = asset_get_index("scr_bounty_revamp_commission_query");
    
    if (_available == -1 || _query == -1 || !script_execute(_available, _contract))
        return false;
    
    var _state = script_execute(_query, _contract);
    var _chinese = global.language == 3;
    
    if (_state >= 0)
    {
        ds_list_add(_names, "BountyRevamp_CommissionDialogue", _chinese ? "商会委托" : "Guild commissions");
        ds_list_add(_descriptions, 1, 0);
    }
    
    return _state >= 0;
}
