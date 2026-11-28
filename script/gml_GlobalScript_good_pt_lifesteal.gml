function good_pt_lifesteal()
{
    var d;
    
    if (argument[0] == 1)
        d = 60;
    else if (argument[0] == 2)
        d = 60;
    else
        d = 30;
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    scr_effect_create(6119, d * _duration_coef, id, id);
    return 0;
}
