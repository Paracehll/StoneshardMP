if (instance_exists(owner) && instance_exists(target))
{
    var _target = target;
    var _buff = -4;
    
    with (owner)
    {
        if (id != _target)
        {
            with (_target)
            {
                if (!is_player())
                    _buff = scr_temp_incr_atr("CTA", -300, 1, id, id);
            }
        }
        
        var hit = scr_skill_attack();
        
        with (_buff)
            instance_destroy();
        
        scr_hit_deformation(_target, 5660);
        
        with (_target)
        {
            with (scr_guiAnimation(1768, 1, 1, 0))
                scr_set_lt();
        }
        
        if (hit)
        {
            if (id == _target)
            {
                scr_effect_create(6107, 12, id, id);
            }
            else
            {
                scr_effect_create(6107, 6, id, id);
                scr_effect_create(6107, 6, _target, id);
            }
        }
    }
}

event_inherited();
