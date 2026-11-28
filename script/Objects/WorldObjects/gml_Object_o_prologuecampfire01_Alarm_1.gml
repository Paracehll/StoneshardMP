if (room == r_p_Waterfall && image_speed > 0)
{
    if (!audio_is_playing(snd_safe_place_theme))
        audio_play_sound(snd_safe_place_theme, 4, 0);
}
