event_inherited();

if (!is_load)
{
    with (owner)
    {
        with (scr_guiAnimation(2099, 1, 1, 0))
        {
            scr_audio_play_at(231);
            scr_set_lt();
            scr_set_lt_multiplier(2);
        }
    }
    
    scr_skill_set_alarm(5, 30, id, 1, owner);
}

event_user(5);

if (is_player(target) && is_player(owner))
    instance_destroy();
