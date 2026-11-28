function scr_bounty_revamp_commission_dialogue_open()
{
    var _contract = argument[0];
    var _available = asset_get_index("scr_bounty_revamp_commission_is_available");
    var _start = asset_get_index("scr_dialogue_start");
    
    if (_available == -1 || _start == -1 || !is_numeric(_contract) || !instance_exists(_contract) || !script_execute(_available, _contract) || !instance_exists(o_player) || instance_exists(o_dialogue) || instance_exists(o_trade_inventory) || instance_exists(o_stash_inventory) || instance_exists(o_ingame_menu_button) || instance_exists(o_craftingMenu) || !variable_global_exists("__dialogue_flow_data") || !is_struct(global.__dialogue_flow_data))
        return false;
    
    if (variable_instance_get_ext(5376, "in_battle", 0) > 0)
    {
        scr_actionsLogAddMessage((global.language == 3) ? "~y~赏金商会：~/~战斗中无法办理委托。" : "~y~Bounty Guild:~/~ commissions cannot be handled during combat.");
        return false;
    }
    
    var _variables = json_parse("{}");
    variable_struct_set(_variables, "bounty_contract", _contract);
    var _context = gml_Script_scr_bounty_revamp_commission_dialogue_context(_variables);
    
    if (!is_struct(_context))
        return false;
    
    variable_struct_set(global.__dialogue_flow_data, _context.RootFragment, _context);
    var _dialog = -4;
    
    with (o_player)
        _dialog = script_execute(_start, "bounty_revamp_guild_commissions", _variables);
    
    return is_numeric(_dialog) && instance_exists(_dialog);
}
