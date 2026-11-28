sprite_index = animation_sprite;
scr_set_lt();

if (!audio_is_playing(snd))
    snd = scr_audio_play_at_loop(2166, 260);
