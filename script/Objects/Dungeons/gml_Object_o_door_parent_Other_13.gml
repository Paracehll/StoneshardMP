scr_noise_produce(scr_noise_door(), grid_x, grid_y);

if (!is_execute)
{
    if (!audio_is_playing(sound_open))
        scr_audio_play_at(sound_open);
    
    image_speed = 0.5;
    is_visisble_lock = false;
}
else if (!is_end)
{
    if (!audio_is_playing(sound_close))
        scr_audio_play_at(sound_close);
    
    image_speed = -0.5;
}
