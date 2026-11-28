if (sprite_index == s_sealofinsight_groundmark_end)
{
    instance_destroy();
}
else
{
    sprite_index = s_sealofinsight_groundmark;
    
    if (!audio_is_playing(snd))
        snd = scr_audio_play_at_loop(2196);
}

scr_set_lt();
