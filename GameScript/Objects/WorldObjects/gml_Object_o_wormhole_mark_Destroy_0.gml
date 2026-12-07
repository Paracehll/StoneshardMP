event_inherited();
is_delete = true;
scr_animation_blocker_delete();

if (instance_exists(owner))
{
    var _id = id;
    var _kd_reduce = 2 * (owner.Miracle_Power / 100) * is_crit;
    global.skill_can_cast = true;
    
    if (is_player(owner))
    {
        with (o_skill_wormhole_ico)
        {
            var _kd;
            
            if (!global.is_nocd)
            {
                _kd = math_round(maxKD) - _kd_reduce;
                scr_set_kd(skill, "KD", _kd);
                last_activated = _id.force;
            }
            
            save_counter = 0;
            
            with (child_skill)
            {
                if (!global.is_nocd)
                {
                    scr_set_kd(skill, "KD", _kd);
                    last_activated = _id.force;
                }
                
                cd_delay = 0;
                save_counter = 0;
                event_user(6);
            }
        }
    }
    
    with (target)
    {
        with (scr_instance_exists_in_list(5204))
            instance_destroy();
    }
    
    if (force)
    {
        if (is_player(owner))
            scr_allturn();
    }
    else
    {
        with (o_fogrender)
            event_user(2);
    }
}
