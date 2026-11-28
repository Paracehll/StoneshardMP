if (is_play_add_sound)
{
    var num1 = irandom(ds_list_size(crypt_hor) - 1);
    num1 = scr_pseudo_random(ds_list_size(crypt_hor) - 1, num1);
    global.choir_snd = audio_play_sound(ds_list_find_value(crypt_hor, num1), 1, 0);
}
else if (audio_is_playing(global.choir_snd))
{
    audio_stop_sound(global.choir_snd);
}
