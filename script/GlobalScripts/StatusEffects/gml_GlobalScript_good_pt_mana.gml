function good_pt_mana()
{
    var d;
    
    if (argument[0] == 1)
        d = 100;
    else if (argument[0] == 2)
        d = 50;
    else
        d = 25;
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    scr_restore_mp(id, d * _duration_coef, scr_actionsLogGetName(other.id));
    return 0;
}
