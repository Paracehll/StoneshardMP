if (!is_close && !global.skill_activate)
{
    if (!audio_is_playing(snd_close_conteiner))
        audio_play_sound(snd_close_conteiner, 1, 0);
    
    event_user(13);
}
