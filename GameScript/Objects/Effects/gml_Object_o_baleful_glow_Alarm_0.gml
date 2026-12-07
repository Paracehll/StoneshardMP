with (target)
{
    scr_effect_create(2029, 1, id, id);
    
    with (scr_guiAnimation(2426, 1, 1, 0))
        scr_set_lt();
    
    scr_audio_play_at(2530);
}

with (owner)
{
    with (scr_guiAnimation(6538, 1, 1, 0))
        scr_set_lt();
    
    scr_audio_play_at(412);
}

instance_destroy();
