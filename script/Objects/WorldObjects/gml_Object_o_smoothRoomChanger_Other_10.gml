global.is_load_game = false;
global.player_class = 6978;
global.playerGridX = -4;
global.playerGridY = -4;
scr_saveDataMapInit();
scr_classInit("parameters");
scr_newGame();
roomNext = 668;

with (overlay)
    roomStartAlarm = room_speed * 2;
