if (!audio_is_playing(ambience_snd))
    ambience_snd = scr_audio_play_at_loop(ambience_sound, 1170);

alarm[0] = room_speed / 2;

if (!audio_is_playing(music_snd))
    music_snd = scr_audio_play_at_loop(main_sound, 1170);
