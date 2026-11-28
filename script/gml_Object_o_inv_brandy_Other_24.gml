event_inherited();
audio_play_sound(snd_gui_drink_potion, 3, 0);
scr_effect_create(5938, 180 * (((1.25 + (0.01 * scr_atr("Hunger"))) - (0.025 * o_player.Vitality)) * (1 - (o_player.Toxicity_Resistance / 100))));
