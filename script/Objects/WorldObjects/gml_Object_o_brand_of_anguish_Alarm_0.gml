if (instance_exists(owner) && instance_exists(target))
{
    var hit;
    
    with (owner)
        hit = scr_skill_attack();
    
    if (hit)
    {
        var _buff = -4;
        
        with (target)
        {
            with (scr_guiAnimation(14401, 1, 1, 0))
                scr_set_lt();
            
            var _array = scr_instance_in_list(6050, buffs, true);
            
            if (is_array(_array))
                _buff = _array[irandom(array_length(_array) - 1)];
        }
        
        if (_buff)
        {
            with (_buff)
                instance_destroy();
            
            scr_temp_incr_atr("Lifesteal", 9, -4, owner, owner);
        }
    }
}

event_inherited();
