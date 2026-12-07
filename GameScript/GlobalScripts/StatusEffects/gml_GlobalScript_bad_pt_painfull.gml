function bad_pt_painfull()
{
    var d;
    
    if (argument[0] == 1)
        d = 80;
    else if (argument[0] == 2)
        d = 40;
    else
        d = 20;
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    scr_pain_change(id, d * _duration_coef);
    return 0;
}
