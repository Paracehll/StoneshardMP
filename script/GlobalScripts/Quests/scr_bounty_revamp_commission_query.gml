function scr_bounty_revamp_commission_query()
{
    var _contract = argument[0];
    var _apply_cancel = asset_get_index("scr_bounty_revamp_commission_journal_apply_cancel");
    
    if (_apply_cancel != -1)
        script_execute(_apply_cancel, _contract);
    
    var _ensure = asset_get_index("scr_bounty_revamp_commission_ensure");
    
    if (_ensure == -1 || !script_execute(_ensure, _contract))
        return -1;
    
    return ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_state", 0);
}
