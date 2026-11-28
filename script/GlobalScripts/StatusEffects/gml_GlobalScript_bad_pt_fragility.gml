function bad_pt_fragility()
{
    var d;
    
    if (argument[0] == 1)
        d = 40;
    else if (argument[0] == 2)
        d = 20;
    else
        d = 15;
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    scr_effect_create(5941, d * _duration_coef, id, id);
    return 0;
}
