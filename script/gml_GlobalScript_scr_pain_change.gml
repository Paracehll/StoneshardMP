function scr_pain_change()
{
    var _target = argument[0];
    
    with (_target)
    {
        if (is_simple)
            return 0;
        
        var miss_hp = 0;
        var _isPlayer = is_player();
        var change = argument[1];
        
        if (argument_count > 2)
            miss_hp = argument[2];
        
        scr_painlimit(_isPlayer, miss_hp);
        
        if (change > 0)
            change = change * (1 - (Pain_Resistance / 100));
        
        if (!_isPlayer)
        {
            if (Pain_Immunity)
            {
                change = 0;
            }
            else
            {
                var _pain_change = Pain + change;
                
                if (change > 0 && _pain_change > Pain_Limit)
                    _pain_change = max(Pain, Pain_Limit);
                
                Pain = clamp(_pain_change, 0, 100);
                scr_check_condition(Pain, 6040, 6041, 6042, 6039, 25, 50, 75);
            }
        }
        else
        {
            var _pain = scr_atr("Pain");
            var _pain_change = _pain + change;
            
            if (change > 0 && _pain_change > Pain_Limit)
                _pain_change = max(_pain, Pain_Limit);
            
            scr_atr_set("Pain", clamp(_pain_change, 0, 100));
            scr_paincheck();
        }
    }
}
