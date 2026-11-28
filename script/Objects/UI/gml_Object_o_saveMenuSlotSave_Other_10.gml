var _smoothChanger = -4;

if (room == global.mainMenuRoom)
{
    audio_play_sound(snd_ui_menu_start_game_st, 4, 0);
    _smoothChanger = scr_smoothRoomChange(-4, [2]);
}
else
{
    _smoothChanger = scr_smoothRoomChange(-4, [14, 2]);
}

if (_smoothChanger != -4)
{
    global.slotLoaded = false;
    ds_map_set(global.slotsMap, "lastCharacter", slotDirName);
    ds_map_set(global.slotsMap, "lastSave", saveDirName);
}
