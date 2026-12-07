var _voice_object = instance_nearest(x, y, voice_object);

if ((_voice_object && instance_exists(_voice_object) && _voice_object.state != "KO") || instance_nearest(x, y, additional_object))
{
    if (!audio_is_playing(loop_sound))
        loop_sound = scr_audio_play_at_loop(loop_asset, 390);
    
    if (!audio_is_playing(sound) && ds_list_size(voice_sound_list))
    {
        var snd = scr_random_snd_list(voice_sound_list);
        sound = scr_audio_play_at(snd, 442);
    }
    
    alarm[0] = random_range(alarm_range_min, alarm_range_max);
}
else
{
    if (audio_is_playing(loop_sound))
        audio_stop_sound(loop_sound);
    
    if (audio_is_playing(sound))
        audio_stop_sound(sound);
}
