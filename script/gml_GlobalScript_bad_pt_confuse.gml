function bad_pt_confuse()
{
    var d;
    
    if (argument[0] == 1)
        d = 8;
    else if (argument[0] == 2)
        d = 4;
    else
        d = 3;
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    scr_effect_create(5930, d * _duration_coef, id, id);
    return 0;
}
