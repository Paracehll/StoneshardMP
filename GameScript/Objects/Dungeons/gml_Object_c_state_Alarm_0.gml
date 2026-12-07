audio_play_sound(buff_snd, 3, 0);
need_info = 0;
info_height = 0;
achivmentListCheck("Ups_and_Downs", object_get_name(object_index));

if (is_positive_state)
    scr_characterStatsUpdateAdd("psyPositive", 1);
else
    scr_characterStatsUpdateAdd("psyNegative", 1);
