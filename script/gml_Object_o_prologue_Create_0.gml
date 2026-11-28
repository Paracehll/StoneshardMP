image_speed = 0.5;

if (!audio_is_playing(snd_prologue_menu_ambience))
{
    audio_group_stop_all(1);
    audio_group_stop_all(3);
    audio_group_set_gain(1, 0, 0);
    audio_play_sound(snd_prologue_menu_ambience, 2, 1);
    audio_group_set_gain(1, global.gain_music, 2000);
    audio_group_set_gain(3, global.gain_ambience, 1000);
}

alarm[0] = 1;
