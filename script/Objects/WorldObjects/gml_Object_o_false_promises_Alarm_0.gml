with (target)
{
    scr_effect_create(6107, 4, id, id);
    scr_audio_play_at(2173);
    
    with (scr_guiAnimation(15031, 1, 1, 0))
        scr_set_lt();
}

with (owner)
{
    var _buff = scr_instance_exists_in_list(6102);
    
    if (_buff)
    {
        with (_buff)
            duration = math_round(4 + !target.buffs_is_change);
    }
    else
    {
        with (scr_effect_create(6102, 4, id, id))
        {
            stage = 1;
            event_user(5);
        }
    }
}

event_inherited();
