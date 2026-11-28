scr_escapeButtonListRemove();

if (fullscreen)
{
    with (o_db_crowbar)
        event_user(6);
    
    audio_sound_gain(music_snd, 0, 1800);
    audio_group_set_gain(4, global.gain_sfx, 2000);
    audio_group_set_gain(3, global.gain_ambience, 2000);
    audio_group_set_gain(1, global.gain_music, 2000);
    audio_play_sound(snd_global_map_close, 1, 0);
    audio_sound_gain(music_snd, 0, 1800);
    global.music_position_map = audio_sound_get_track_position(music_snd);
    
    with (instance_create_depth(x, y, 0, o_audio_stopper))
        snd = other.music_snd;
}

if (journal == -4)
{
    instance_destroy();
}
else
{
    fullscreen = !fullscreen;
    event_user(0);
}
