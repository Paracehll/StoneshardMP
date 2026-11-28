function good_pt_regeneration()
{
    var d;
    
    if (argument[0] == 1)
        d = 30;
    else if (argument[0] == 2)
        d = 15;
    else
        d = 15;
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    scr_effect_create(6118, d * _duration_coef, id, id);
    return 0;
}
