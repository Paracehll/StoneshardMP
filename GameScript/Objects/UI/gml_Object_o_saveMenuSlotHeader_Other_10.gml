if (!active)
{
    event_user(1);
    audio_play_sound(snd_combobox_on, 4, 0);
}
else
{
    event_user(2);
    audio_play_sound(snd_combobox_off, 4, 0);
}
