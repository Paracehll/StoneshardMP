audio_stop_all();
global.is_load_game = false;
global.player_class = 6989;
global.playerGridX = -4;
global.playerGridY = -4;
scr_saveDataMapInit();
scr_classInit("parameters");
scr_newGame();
scr_smoothRoomChange(646, [], room_speed / 2, true);
