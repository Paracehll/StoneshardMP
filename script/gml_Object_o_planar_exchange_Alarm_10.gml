if (array_length(target_array) == 0)
    array_push(target_array, target, owner);

with (owner)
{
    with (scr_guiAnimation(15659, 1, 1, 0))
        scr_set_lt();
    
    scr_audio_play_at(488);
}

event_inherited();
