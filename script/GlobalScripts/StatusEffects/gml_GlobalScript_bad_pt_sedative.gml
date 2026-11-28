function bad_pt_sedative()
{
    var d;
    
    if (argument[0] == 1)
        d = 12;
    else if (argument[0] == 2)
        d = 4;
    else
        d = 5;
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    scr_effect_create(5925, d * _duration_coef, id, id);
    return 0;
}
