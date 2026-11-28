if (instance_exists(target) && instance_exists(owner))
{
    var _owner = owner;
    target = scr_shoot_target_miss(target, owner, 60 + (1.5 * owner.PRC), false);
    var _buff = -4;
    var _shield = -4;
    
    with (target)
    {
        if (variable_instance_exists(id, "size") && instance_is(id, 3804))
        {
            _shield = scr_instance_exists_in_list(259);
            
            if (size != "tiny" && size != "giant")
            {
                if (!_shield)
                    _buff = scr_create_debuff_net(id, other.owner);
            }
        }
    }
    
    if (!_buff)
    {
        with (target)
        {
            scr_audio_play_at(1816);
            
            with (scr_guiAnimation(16362, 1, 1, 0))
            {
                scale_update = false;
                image_xscale = _owner.image_xscale;
            }
            
            if (!_shield)
            {
                with (scr_loot(4477, x, y, 100))
                {
                    event_user(2);
                    ds_map_set(data, "Duration", 6);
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

instance_destroy();
