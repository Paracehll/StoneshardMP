if (active)
{
    event_user(13);
    event_user(10);
    audio_play_sound(snd_combobox_off, 4, 0);
}
else
{
    event_user(12);
    event_user(11);
    audio_play_sound(snd_combobox_on, 4, 0);
}
