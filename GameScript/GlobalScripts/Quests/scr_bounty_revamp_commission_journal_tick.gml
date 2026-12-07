function scr_bounty_revamp_commission_journal_tick()
{
    if (!instance_exists(o_player) || !instance_exists(o_inventory))
        return false;
    
    var _last = variable_instance_get_ext(5376, "bounty_revamp_journal_last_tick", -1000);
    
    if (current_time >= _last && (current_time - _last) < 1000)
        return false;
    
    variable_instance_set(5376, "bounty_revamp_journal_last_tick", current_time);
    return gml_Script_scr_bounty_revamp_commission_journal_sync();
}
