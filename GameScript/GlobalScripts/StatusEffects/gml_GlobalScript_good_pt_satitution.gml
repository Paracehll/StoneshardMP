function good_pt_satitution()
{
    var d;
    
    if (argument[0] == 1)
        d = 75;
    else if (argument[0] == 2)
        d = 50;
    else
        d = 25;
    
    if (is_player())
    {
        scr_atr_incr("Hunger", -d);
        scr_atr_incr("Thirsty", -d);
    }
    
    return 0;
}
