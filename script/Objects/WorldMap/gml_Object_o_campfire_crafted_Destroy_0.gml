event_perform_object(c_broken, ev_destroy, 0);
event_inherited();
audio_stop_sound(sound_id);
sound_id = -4;
instance_destroy(light);
light = -4;
scr_loot_drop_saved(true);
