if (instance_exists(owner) && instance_exists(target))
{
    var _arrow = -4;
    scr_skill_call_buff(6071, owner);
    var _target;
    
    with (owner)
    {
        force_attack = true;
        
        if (other.target.object_index == o_attacked_target)
            _target = 5287;
        else
            _target = scr_shoot_target_miss(other.target, id);
    }
    
    if (_target)
    {
        var _buff = -4;
        var _is_buff_exist = false;
        
        with (owner)
        {
            _buff = scr_instance_exists_in_list(6847);
            
            if (!_buff)
            {
                _buff = scr_effect_create(6847, 15, id, id);
            }
            else
            {
                _is_buff_exist = true;
                
                with (_buff)
                    duration = 16;
            }
            
            scr_skill_call_passive(6497, id);
            
            if (!is_player() && isCrossbowmanEnemy)
                crossbowIsLoaded = false;
            
            _arrow = scr_throw(_target, false, other.target);
            
            if (_arrow)
            {
                with (_arrow)
                    is_skill = true;
            }
        }
        
        if (!_arrow)
        {
            event_inherited();
            exit;
        }
        
        final_target = _target;
        
        if (!scr_instance_exists_in_list(5910, target.buffs))
        {
            scr_effect_create(5910, 15, target, owner);
            
            if (_is_buff_exist)
            {
                with (_buff)
                {
                    stage++;
                    event_user(5);
                }
            }
        }
        else
        {
            with (scr_instance_exists_in_list(5910, target.buffs))
                duration = 16;
        }
    }
    else
    {
        event_inherited();
    }
}
else
{
    event_inherited();
}
