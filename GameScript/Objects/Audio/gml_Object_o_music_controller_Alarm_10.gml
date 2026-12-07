if (music_fading)
{
    audio_group_set_gain(1, 0, 0);
    audio_group_set_gain(3, 0, 0);
}

if (!is_battle)
    audio_stop_sound(battle_music);

audio_group_set_gain(4, 0, 0);
audio_group_set_gain(1, global.gain_music, 1800);
audio_group_set_gain(3, global.gain_ambience, 1800);
audio_group_set_gain(4, global.gain_sfx, 1800);
audio_group_set_gain(5, global.gain_special, 2000);
