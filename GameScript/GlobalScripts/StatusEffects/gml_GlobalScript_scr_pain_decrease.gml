function scr_pain_decrease(arg0 = false)
{
    if (is_simple)
        return 0;
    
    scr_painlimit(arg0);
    var _pain = Pain;
    
    if (arg0)
        _pain = scr_atr("Pain");
    
    if (HP > (max_hp * 0.95))
        Pain_Change -= 0.04;
    else if (HP > (max_hp * 0.8))
        Pain_Change -= 0.01;
    else if (!scr_instance_exists_in_list(5903))
        Pain_Change -= 0.01;
    
    var change = Pain_Change;
    
    if (Pain_Limit < _pain)
        change -= 0.25;
    
    if (_pain > 0 || change > 0)
        scr_pain_change(id, change);
    
    Pain_Change = 0;
}
