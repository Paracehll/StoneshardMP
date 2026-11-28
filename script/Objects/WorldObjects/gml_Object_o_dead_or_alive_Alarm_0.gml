scr_effect_create(7429, 1, target, owner);

with (target)
{
    with (scr_guiAnimation(10194, 1, 1, 0))
        scr_set_lt();
    
    scr_audio_play_at(492);
}

instance_destroy();
