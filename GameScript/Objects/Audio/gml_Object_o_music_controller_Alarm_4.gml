if (is_play_add_sound)
{
    if (!audio_is_playing(main_snd))
    {
        var list = encounter_music;
        main_snd = audio_play_sound(scr_random_snd_list(list), 1, 0);
    }
}
