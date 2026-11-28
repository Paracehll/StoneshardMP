event_inherited();

with (target)
{
    if (!audio_is_playing(cough_snd) && scr_chance_value(2))
    {
        if (ds_list_size(cought_list) > 0)
        {
            var _snd = scr_random_snd_list(cought_list);
            cough_snd = scr_audio_play_at(_snd);
            scr_random_speech("cough", string_to_real(ds_map_find_value(global.speech_chance, "cough")), id);
        }
    }
}
