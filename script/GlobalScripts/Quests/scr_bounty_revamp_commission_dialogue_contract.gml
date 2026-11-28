function scr_bounty_revamp_commission_dialogue_contract()
{
    if (!variable_global_exists("dialogue_current") || !is_struct(global.dialogue_current) || !variable_struct_exists(global.dialogue_current, "RootFragment") || global.dialogue_current.RootFragment != "bounty_revamp_guild_commissions" || !variable_struct_exists(global.dialogue_current, "Variables") || !is_struct(global.dialogue_current.Variables))
        return -4;
    
    var _contract = variable_struct_get(global.dialogue_current.Variables, "bounty_contract");
    var _available = asset_get_index("scr_bounty_revamp_commission_is_available");
    
    if (_available == -1 || !is_numeric(_contract) || !instance_exists(_contract) || !script_execute(_available, _contract))
        return -4;
    
    return _contract;
}
