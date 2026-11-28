function good_pt_healing()
{
    var dhp;
    
    if (argument[0] == 1)
        dhp = ceil(0.66 * max_hp);
    else if (argument[0] == 2)
        dhp = ceil(0.5 * max_hp);
    else
        dhp = ceil(0.25 * max_hp);
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    scr_restore_hp(id, dhp * _duration_coef, scr_actionsLogGetName(other.id));
    return 0;
}
