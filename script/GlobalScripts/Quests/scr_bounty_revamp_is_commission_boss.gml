function scr_bounty_revamp_is_commission_boss()
{
    var _enemy = argument[0];
    
    if (!instance_exists(_enemy))
        return false;
    
    if (variable_instance_get_ext(_enemy, "isBoss", false) || variable_instance_get_ext(_enemy, "isMiniboss", false))
        return true;
    
    var _category = variable_instance_get_ext(_enemy, "mob_category1", "");
    return _category == "Boss" || _category == "Cave Boss";
}
