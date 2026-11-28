function good_pt_curiosity()
{
    var d;
    
    if (argument[0] == 1)
        d = 120;
    else if (argument[0] == 2)
        d = 90;
    else
        d = 60;
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    scr_effect_create(6099, d * _duration_coef, id, id);
    return 0;
}
