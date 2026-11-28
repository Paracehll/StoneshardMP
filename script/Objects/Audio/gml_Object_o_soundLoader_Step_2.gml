if (alarm[0] == -1 && audio_group_is_loaded(1) && audio_group_is_loaded(3) && audio_group_is_loaded(5) && audio_group_is_loaded(7) && audio_group_is_loaded(4) && audio_group_is_loaded(6))
{
    audio_group_set_gain(4, global.gain_sfx, 0);
    audio_group_set_gain(1, global.gain_music, 0);
    audio_group_set_gain(6, global.gain_dialog, 0);
    audio_group_set_gain(3, global.gain_ambience, 0);
    audio_group_set_gain(5, global.gain_special, 0);
    audio_group_set_gain(7, global.gain_special_music, 0);
    audio_master_gain(global.gain);
    instance_destroy();
}
