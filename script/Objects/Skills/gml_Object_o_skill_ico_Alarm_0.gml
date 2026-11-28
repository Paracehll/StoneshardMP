depth = -12900;
select = true;
global.skill_select = true;
hoverID = scr_hoverDestroy(hoverID, false);
scr_guiPositionOffsetUpdate(id, global.guiMouseX - x, global.guiMouseY - y);

if (!audio_is_playing(snd_gui_drag_ico))
    audio_play_sound(snd_gui_drag_ico, 3, 0);
