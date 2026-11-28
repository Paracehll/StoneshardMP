function scr_audio_play_random_volume(arg0)
{
    var _snd = audio_play_sound(arg0, 1, 0);
    var _gain = random_range(0.8, 1);
    audio_sound_gain(_snd, _gain, 0);
}
