function bad_pt_hunger()
{
    var d;
    
    if (argument[0] == 1)
        d = 50;
    else if (argument[0] == 2)
        d = 25;
    else
        d = 20;
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    if (is_player())
        scr_atr_incr("Hunger", d * _duration_coef);
    
    return 0;
}
