if (is_play_add_sound)
{
    if (scr_chance_value(60))
    {
        alarm[2] = 1;
    }
    else
    {
        var num = irandom(ds_list_size(crypt_instrumental) - 1);
        num = scr_pseudo_random(ds_list_size(crypt_instrumental) - 1, num);
        global.inst_snd = audio_play_sound(ds_list_find_value(crypt_instrumental, num), 1, 0);
    }
}
else if (audio_is_playing(global.inst_snd))
{
    audio_stop_sound(global.inst_snd);
}
