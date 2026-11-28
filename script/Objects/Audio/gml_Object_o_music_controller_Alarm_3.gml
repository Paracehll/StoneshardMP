if (is_play_add_sound && !inhouse)
{
    if (!audio_is_playing(main_snd) && !audio_is_playing(intro_music))
    {
        var list = village_music_afternoon;
        
        if (is_night)
            list = village_music_night;
        else if (is_morning)
            list = village_music_dawn;
        
        main_snd = audio_play_sound(scr_random_snd_list(list), 1, 0);
    }
}
