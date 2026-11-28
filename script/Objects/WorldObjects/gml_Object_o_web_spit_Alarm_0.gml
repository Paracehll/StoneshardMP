if (instance_exists(owner) && instance_exists(target))
{
    target = scr_shoot_target_miss(target, owner, 80 + owner.PRC, false);
    
    if (instance_exists(target))
    {
        var _owner = owner;
        var _buff = -4;
        var _shield = false;
        
        with (target)
        {
            if (variable_instance_exists(id, "size") && instance_is(id, 3804))
            {
                _shield = scr_instance_exists_in_list(259);
                
                if (size != "tiny" && size != "giant")
                {
                    if (!_shield)
                        _buff = scr_effect_create(9611, irandom_range(6, 8), id, _owner);
                }
            }
        }
        
        if (_buff)
        {
            Caustic_Damage = 8;
            Poison_Damage = 4;
            scr_skill_damage(target, false);
            
            with (target)
                scr_audio_play_at(555);
        }
        else
        {
            with (target)
            {
                if (!_shield)
                {
                    with (scr_guiAnimation(15771, 1, 1, 0))
                    {
                        scr_audio_play_at(555);
                        scale_update = false;
                        image_xscale = _owner.image_xscale;
                    }
                }
                else
                {
                    scr_skill_call_buff(259, id, "absorb");
                }
            }
        }
    }
}

instance_destroy();
