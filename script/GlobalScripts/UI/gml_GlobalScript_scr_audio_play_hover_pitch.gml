function scr_audio_play_hover_pitch(arg0)
{
    if (arg0 != -4)
        audio_sound_pitch(audio_play_sound(arg0, 2, false), random_range(0.95, 1.05));
}
