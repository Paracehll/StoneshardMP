if (!active)
{
    event_user(1);
    audio_play_sound(snd_ui_open_window_st, 1, 0);
}
else
{
    event_user(2);
    audio_play_sound(snd_ui_close_window_st, 1, 0);
}
