function scr_bounty_revamp_dialogue_context_create()
{
    var _root = argument[0];
    var _variables = (argument_count > 1) ? argument[1] : undefined;
    
    if (_root != "bounty_revamp_guild_commissions")
        return scr_dialogue_context_create(_root, _variables);
    
    var _context = gml_Script_scr_bounty_revamp_commission_dialogue_context(_variables);
    
    if (is_struct(_context))
        scr_dialogue_context_set(_context);
    
    return _context;
}
