function bad_pt_manaburn()
{
    var d;
    
    if (argument[0] == 1)
        d = 80;
    else if (argument[0] == 2)
        d = 20;
    else
        d = 25;
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    scr_restore_mp(id, -d * _duration_coef, scr_actionsLogGetName(other.id));
    return 0;
}
