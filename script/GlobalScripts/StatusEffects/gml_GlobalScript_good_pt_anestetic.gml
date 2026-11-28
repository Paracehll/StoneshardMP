function good_pt_anestetic()
{
    var d;
    
    if (argument[0] == 1)
        d = 60;
    else if (argument[0] == 2)
        d = 30;
    else
        d = 15;
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    scr_temp_incr_atr("Pain_Resistance", 100, d * _duration_coef, id, id);
    scr_pain_change(id, -100);
    return 0;
}
