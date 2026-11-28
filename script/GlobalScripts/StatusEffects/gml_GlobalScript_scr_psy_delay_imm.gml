function scr_psy_delay_imm(arg0, arg1, arg2 = 0, arg3 = false)
{
    if (!(room != r_p_tutorial && global.__psy_is_active))
        exit;
    
    var _delay_set = true;
    var _object = scr_psy_state_get_object(arg0);
    
    if (instance_exists(_object))
    {
        with (_object)
        {
            var _duration_new = duration - arg2;
            _duration_new = max(_duration_new, 0);
            
            if (!have_duration)
                _duration_new = -1;
            
            if (have_duration && _duration_new == 0)
                _delay_set = false;
            
            if (_duration_new != 0)
                scr_psy_set(arg0, _duration_new);
            
            instance_destroy();
        }
    }
    
    if (_delay_set)
    {
        var _delay_key = scr_psy_delay_get_key(arg0);
        
        if (arg3)
            scr_psy_set(_delay_key, scr_psy_get(_delay_key) + math_round(arg1));
        else
            scr_psy_set(_delay_key, math_round(arg1));
    }
}
