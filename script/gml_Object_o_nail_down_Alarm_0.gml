if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6075, owner);
    var _immob;
    
    with (target)
        _immob = scr_instance_exists_in_list(5922);
    
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        scr_audio_play_at(2081);
        var hit = scr_skill_attack("spear");
        
        if (hit && scr_instance_exists_in_list(5922, other.target.buffs))
        {
            if (!_immob)
            {
                with (other.target)
                {
                    with (scr_guiAnimation(1109, 1, 1, 0))
                        scr_set_lt();
                }
            }
        }
    }
}

event_inherited();
