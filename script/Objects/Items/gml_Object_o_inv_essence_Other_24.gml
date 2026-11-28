event_inherited();
scr_characterStatsUpdateAdd("usedEssence", 1);
audio_play_sound(snd_gui_drink_potion, 3, 0);

with (o_player)
    scr_guiAnimation(1996, 1, 1, 0, false);
