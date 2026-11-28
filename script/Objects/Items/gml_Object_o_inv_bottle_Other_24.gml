event_inherited();
scr_characterStatsUpdateAdd("usedPotions", 1);
scr_effect_create(5938, 60 * (((1.25 + (0.01 * scr_atr("Hunger"))) - (0.025 * o_player.Vitality)) * (1 - (o_player.Toxicity_Resistance / 100))));
