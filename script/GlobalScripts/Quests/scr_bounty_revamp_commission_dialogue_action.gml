function scr_bounty_revamp_commission_dialogue_action()
{
    var _action = argument[0];
    var _kind = (argument_count > 1) ? argument[1] : 0;
    var _contract = gml_Script_scr_bounty_revamp_commission_dialogue_contract();
    
    if (!instance_exists(_contract) || !instance_exists(o_player) || variable_instance_get_ext(5376, "in_battle", 0) > 0 || instance_exists(o_trade_inventory) || instance_exists(o_stash_inventory) || instance_exists(o_ingame_menu_button) || instance_exists(o_craftingMenu))
    {
        scr_actionsLogAddMessage((global.language == 3) ? "~y~赏金商会：~/~请随身携带契约，待安全时再来。" : "~y~Bounty Guild:~/~ carry the contract and return when it is safe.");
        return 0;
    }
    
    var _script = asset_get_index(_action);
    
    if (_script == -1)
        return 0;
    
    if (_action == "scr_bounty_revamp_commission_accept")
        return script_execute(_script, _contract, _kind) ? 1 : 0;
    
    if (_action == "scr_bounty_revamp_commission_claim" || _action == "scr_bounty_revamp_commission_abandon")
        return script_execute(_script, _contract) ? 1 : 0;
    
    return 0;
}
