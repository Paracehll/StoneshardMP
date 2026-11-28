function scr_bounty_revamp_blueprint_mark_delivered()
{
    var _contract = argument[0];
    var _ensure = asset_get_index("scr_bounty_revamp_blueprint_ensure");
    
    if (_ensure == -1 || !script_execute(_ensure, _contract))
        return false;
    
    ds_map_set(_contract.data, "bounty_revamp_blueprint_delivered", true);
    ds_map_set(_contract.data, "bounty_revamp_blueprint_full_notified", false);
    return true;
}
