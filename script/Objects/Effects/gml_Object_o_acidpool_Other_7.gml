if (sprite_index != s_spiderblood_loop)
{
    sprite_index = s_spiderblood_loop;
    scr_set_lt();
    
    if (!audio_is_playing(snd))
        snd = scr_audio_play_at_loop(251);
}
