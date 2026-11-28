with (owner)
{
    if (object_index == o_proselyte_anmarrak_tentacle)
        scr_audio_play_at(658);
    else
        scr_audio_play_at(1764);
    
    with (scr_guiAnimation(1794, 1, 1, 0))
        scr_set_lt();
}

event_inherited();
