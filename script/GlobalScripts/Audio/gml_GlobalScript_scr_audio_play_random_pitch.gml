function scr_audio_play_random_pitch(arg0)
{
    var _snd = audio_play_sound(arg0, 1, 0);
    var _gain = random_range(0.8, 0.9);
    var _pitch = random_range(0.9, 1.1);
    audio_sound_pitch(_snd, _pitch);
    audio_sound_gain(_snd, _gain, 0);
}
