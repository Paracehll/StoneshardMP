event_inherited();
instance_destroy(block_gui);
instance_destroy(background);
scr_escapeButtonListRemove();
audio_group_set_gain(1, global.gain_music, 2000);
