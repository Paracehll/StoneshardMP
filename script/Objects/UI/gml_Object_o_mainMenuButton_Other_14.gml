audio_play_sound(snd_ui_menu_start_game_st, 4, 0);
scr_smoothRoomChange(-4, [2], room_speed / 2, true, true);
scr_loadingCreate(4019, ds_list_find_value(global.other_hover, 22));
