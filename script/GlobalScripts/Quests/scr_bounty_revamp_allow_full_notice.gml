function scr_bounty_revamp_allow_full_notice()
{
    var _item = argument[0];
    
    if (!instance_exists(_item))
        return false;
    
    var _last = variable_instance_get_ext(_item, "bounty_full_msg_time", -100000);
    
    if ((current_time - _last) <= 30000)
        return false;
    
    variable_instance_set(_item, "bounty_full_msg_time", current_time);
    return true;
}
