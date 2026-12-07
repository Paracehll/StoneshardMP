target = scr_skill_reflection(target);

if (instance_exists(owner) && instance_exists(target))
{
    with (target)
    {
        with (scr_guiAnimation(8799, 1, 1, 0))
            scr_set_lt();
        
        scr_audio_play_at(2475);
    }
    
    scr_effect_create(5405, 1, target, owner);
    event_inherited();
}
else
{
    instance_destroy();
}
