scr_adaptiveCloseButtonCreate(id, depth - 1, buttonOffsetLeft, buttonOffsetRight);
block_gui = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850);
background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);
scr_escapeButtonListAdd();
audio_play_sound(snd_note_open, 4, 0);
