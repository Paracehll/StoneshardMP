function good_pt_antivenom()
{
    var d;
    
    if (argument[0] == 1)
        d = 100;
    else if (argument[0] == 2)
        d = 75;
    else
        d = 50;
    
    var _duration_coef = 1;
    
    if (argument_count > 1)
        _duration_coef = argument[1];
    
    if (is_player())
        scr_atr_incr("Intoxication", -d * _duration_coef);
    
    var _poison = scr_instance_exists_in_list(5911);
    
    with (_poison)
        instance_destroy();
    
    return 0;
}
