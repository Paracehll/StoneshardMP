if (!audio_is_playing(ambience_snd))
    ambience_snd = scr_audio_play_at_loop(main_sound, set_sound_distance);

alarm[0] = room_speed / 2;

if (ds_map_find_value(global.timeDataMap, "hours") >= 7 && ds_map_find_value(global.timeDataMap, "hours") < 19)
    audio_sound_gain(ambience_snd, 1, 3000);
else
    audio_sound_gain(ambience_snd, 0, 3000);
