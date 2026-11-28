if (!audio_is_playing(snd_1))
{
    snd_1 = audio_play_sound(snd_church_earthquake_start, 4, 0);
    snd_2 = audio_play_sound(snd_church_earthquake_loop, 4, 1);
}
else
{
    audio_sound_gain(snd_1, global.gain_sfx, 0);
    audio_sound_gain(snd_2, global.gain_sfx, 0);
}
